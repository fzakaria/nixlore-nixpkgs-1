From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.5.5 -> 1.5.6
Date: Sun, 15 Sep 2024 12:03:15 +0000
Message-ID: <341746.c2351562051@nixpkgs.nixlore.dev>
In-Reply-To: <341746@nixpkgs.nixlore.dev>
References: <341746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341746#issuecomment-2351562051
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me accessing the importer i get a `502 Bad Gateway` error from nginx.

From journalctl:
```
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[258]: Warning: require(/nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/../symfony/polyfill-mbstring/bootstrap.php): Failed to open stream: No such file or directory in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php on line 41
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[258]: Fatal error: Uncaught Error: Failed opening required '/nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/../symfony/polyfill-mbstring/bootstrap.php' (include_path='.:/nix/store/jv2c0ycnxx39s5bgx09s6hsildibpiwp-php-8.3.11/lib/php') in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php:41
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[258]: Stack trace:
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[258]: #0 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php(45): {closure}('0e6d7bf4a5811bf...', '/nix/store/3l7z...')
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[258]: #1 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/autoload.php(25): ComposerAutoloaderInit5e97d14bc220a6acc1d0cdb90b71ee13::getLoader()
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[258]: #2 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/artisan(18): require('/nix/store/3l7z...')
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[258]: #3 {main}
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[258]:   thrown in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php on line 41
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[262]: Warning: require(/nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/../symfony/polyfill-mbstring/bootstrap.php): Failed to open stream: No such file or directory in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php on line 41
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[262]: Fatal error: Uncaught Error: Failed opening required '/nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/../symfony/polyfill-mbstring/bootstrap.php' (include_path='.:/nix/store/jv2c0ycnxx39s5bgx09s6hsildibpiwp-php-8.3.11/lib/php') in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php:41
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[262]: Stack trace:
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[262]: #0 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php(45): {closure}('0e6d7bf4a5811bf...', '/nix/store/3l7z...')
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[262]: #1 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/autoload.php(25): ComposerAutoloaderInit5e97d14bc220a6acc1d0cdb90b71ee13::getLoader()
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[262]: #2 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/artisan(18): require('/nix/store/3l7z...')
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[262]: #3 {main}
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[262]:   thrown in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php on line 41
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[263]: Warning: require(/nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/../symfony/polyfill-mbstring/bootstrap.php): Failed to open stream: No such file or directory in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php on line 41
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[263]: Fatal error: Uncaught Error: Failed opening required '/nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/../symfony/polyfill-mbstring/bootstrap.php' (include_path='.:/nix/store/jv2c0ycnxx39s5bgx09s6hsildibpiwp-php-8.3.11/lib/php') in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php:41
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[263]: Stack trace:
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[263]: #0 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php(45): {closure}('0e6d7bf4a5811bf...', '/nix/store/3l7z...')
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[263]: #1 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/autoload.php(25): ComposerAutoloaderInit5e97d14bc220a6acc1d0cdb90b71ee13::getLoader()
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[263]: #2 /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/artisan(18): require('/nix/store/3l7z...')
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[263]: #3 {main}
Sep 15 13:52:10 firefly-importer cj70z5drbmr01msd8j23bfb6g5d29zzv-data-importer-maintenance.sh[263]:   thrown in /nix/store/3l7zg36vyvgxjyqm3f4i2dbybgpwc7w0-firefly-iii-data-importer-1.5.6/vendor/composer/autoload_real.php on line 41
```

BUT, i also get the same error for 1.5.5 of the data-importer and the main firefly package.
All my testing was done on a aarch64-linux machine.
