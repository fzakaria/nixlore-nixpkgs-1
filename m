From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] bookstack: 24.05.3 -> 24.05.4
Date: Wed, 04 Sep 2024 12:05:06 +0000
Message-ID: <339492.c2328791822@nixpkgs.nixlore.dev>
In-Reply-To: <339492@nixpkgs.nixlore.dev>
References: <339492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339492#issuecomment-2328791822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'

I know, we are using github status' wrong.
```
> Illuminate\Foundation\ComposerScripts::postAutoloadDump
> @php artisan package:discover --ansi
   INFO  Discovering packages.  
  laravel/socialite ..................................................... DONE
  laravel/tinker ........................................................ DONE
  nesbot/carbon ......................................................... DONE
  nunomaduro/termwind ................................................... DONE
  socialiteproviders/manager ............................................ DONE
Generated optimized autoload files containing 7344 classes
> @php -r "!file_exists('bootstrap/cache/services.php') || @unlink('bootstrap/cache/services.php');"
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Package operations: 3 installs, 0 updates, 0 removals
  - Downloading symfony/polyfill-php83 (v1.30.0)
  - Downloading intervention/gif (4.1.0)
  - Downloading firebase/php-jwt (v6.10.1)
 0/3 [>---------------------------]   0%    Failed to download symfony/polyfill-php83 from dist: curl error 6 while downloading https://api.github.com/repos/symfony/polyfill-php83/zipball/dbdcdf1a4dcc2743591f1079d0c35ab1e2dcbbc9: Could not resolve host: api.github.com
    Now trying to download from source
  - Syncing symfony/polyfill-php83 (v1.30.0) into cache
    Failed to download intervention/gif from dist: curl error 6 while downloading https://api.github.com/repos/Intervention/gif/zipball/3a2b5f8a8856e8877cdab5c47e51aab2d4cb23a3: Could not resolve host: api.github.com
    Now trying to download from source
  - Syncing intervention/gif (4.1.0) into cache
    Failed to download firebase/php-jwt from dist: curl error 6 while downloading https://api.github.com/repos/firebase/php-jwt/zipball/500501c2ce893c824c801da135d02661199f60c5: Could not resolve host: api.github.com
    Now trying to download from source
  - Syncing firebase/php-jwt (v6.10.1) into cache
 3/3 [============================] 100%
In Git.php line 473:
                                                                               
  Failed to clone https://github.com/symfony/polyfill-php83.git via https, ss  
  h protocols, aborting.                                                       
                                                                               
  - https://github.com/symfony/polyfill-php83.git                              
    Cloning into bare repository '/build/.cache/composer/vcs/https---github.c  
  om-symfony-polyfill-php83.git'...                                            
    fatal: unable to access 'https://github.com/symfony/polyfill-php83.git/':  
   Could not resolve host: github.com                                          
                                                                               
  - git@github.com:symfony/polyfill-php83.git                                  
    Cloning into bare repository '/build/.cache/composer/vcs/https---github.c  
  om-symfony-polyfill-php83.git'...                                            
    error: cannot run ssh: No such file or directory                           
    fatal: unable to fork                                                      
                                                                               
install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [<packages>...]
error: builder for '/nix/store/hpscrkgif0dhzly12pnkmr119acgpmbr-bookstack.drv' failed with exit code 1;
```
