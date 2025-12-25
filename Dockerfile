FROM php:7.4-apache

# Install ekstensi MySQL dan PDO
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Aktifkan mod_rewrite untuk CodeIgniter
RUN a2enmod rewrite

# Salin semua file dari folder lokal ke dalam container
COPY . /var/www/html/

# Ubah kepemilikan file agar bisa diakses Apache
RUN chown -R www-data:www-data /var/www/html

# Set working directory
WORKDIR /var/www/html

# Izinkan .htaccess bekerja
RUN printf "<Directory /var/www/html>\n    AllowOverride All\n</Directory>\n" > /etc/apache2/conf-available/ci3-override.conf \
    && a2enconf ci3-override

EXPOSE 80
