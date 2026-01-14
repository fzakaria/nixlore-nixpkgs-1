From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Wed, 14 Jan 2026 15:47:45 +0000
Message-ID: <422308.r3661442383@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#pullrequestreview-3661442383
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I needed this (for `services.icingaweb2.*`) and tried the PR. Some extensions didn't build, see below.

```nix
(import (builtins.fetchTarball {
  # https://github.com/NixOS/nixpkgs/pull/422308
  url = "https://github.com/drupol/nixpkgs/archive/b0b1ae7d975ceba84c75d1c7260d583d8f89c904.tar.gz";
}) { }).php85.withExtensions (
  { all, ... }:
  with (builtins.trace (builtins.concatStringsSep " " (builtins.attrNames all)) all);
  [
    #amqp # marked as broken
    #apcu # marked as broken
    #ast # marked as broken
    bcmath
    bz2
    calendar
    #couchbase # marked as broken
    ctype
    curl
    #datadog_trace # marked as broken
    dba
    decimal
    #dom # FAILED TEST SUMMARY
    ds
    enchant
    event
    excimer
    exif
    ffi
    fileinfo
    filter
    ftp
    gd
    gettext
    gmp
    #gnupg # marked as broken
    #grpc # implicit declaration of function 'zend_exception_get_default'
    iconv
    #igbinary # ext/standard/php_smart_string.h: No such file or directory
    #imagick # ext/standard/php_smart_string.h: No such file or directory
    #imap # marked as broken
    inotify
    intl
    #ioncube-loader # marked as broken
    ldap
    lexbor
    #luasandbox # passing argument 2 of 'zend_register_internal_class_ex' makes pointer from integer without a cast
    #mailparse # ext/standard/php_smart_string.h: No such file or directory
    maxminddb
    mbstring
    #memcache # ext/standard/php_smart_string_public.h: No such file or directory
    memcached
    meminfo
    memprof
    mongodb
    msgpack
    mysqli
    mysqlnd
    oci8
    opcache
    openssl
    #openssl-legacy # has been removed
    #openswoole # marked as broken
    opentelemetry
    #parallel # marked as broken
    pcntl
    pcov
    pdlib
    pdo
    pdo_dblib
    pdo_mysql
    #pdo_oci # marked as broken
    pdo_odbc
    pdo_pgsql
    pdo_sqlite
    #pdo_sqlsrv # marked as broken
    pgsql
    #phalcon # ext/standard/php_smart_string.h: No such file or directory
    #php-spx # deprecated
    pinba
    posix
    protobuf
    pspell
    rdkafka
    readline
    redis
    relay
    #rrd # ext/standard/php_smart_string.h: No such file or directory
    session
    shmop
    simplexml
    smbclient
    snmp
    #snuffleupagus # too few arguments to function 'php_setcookie'
    soap
    sockets
    sodium
    #spx # marked as broken
    sqlite3
    sqlsrv
    ssh2
    #swoole # marked as broken
    systemd
    sysvmsg
    sysvsem
    sysvshm
    #tideways # Unsupported PHP version
    tidy
    tokenizer
    uri
    uuid
    uv
    vld
    wikidiff2
    xdebug
    xml
    #xmlreader # see dom
    xmlwriter
    #xsl # see dom
    yaml
    #zend_test # see dom
    zip
    zlib
    zstd
  ]
)
```
