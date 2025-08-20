FROM php:8.1-fpm

RUN apt-get update && apt-get install -y \
    libfreetype-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd

RUN mkdir -p /speedtest/ /var/www/html/

COPY backend/ /speedtest/backend/
COPY results/ /speedtest/results/
COPY *.js /speedtest/
COPY docker/servers.json /servers.json
COPY docker/*.php /speedtest/
COPY docker/entrypoint.sh /entrypoint.sh

RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html && chown www-data:www-data /servers.json

WORKDIR /var/www/html

RUN chmod +x /entrypoint.sh


CMD ["/entrypoint.sh"]