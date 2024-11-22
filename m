From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php84: 8.4.0RC4 -> 8.4.1
Date: Fri, 22 Nov 2024 11:08:45 +0000
Message-ID: <357904.c2493502491@nixpkgs.nixlore.dev>
In-Reply-To: <357904@nixpkgs.nixlore.dev>
References: <357904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357904#issuecomment-2493502491
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's a build issue:

```
PASS Bug #80763 (msgfmt_format() does not accept DateTime references) [tests/bug80763.phpt] 
gcc: warning:  -DZEND_COMPILE_DL_EXT=1: linker input file unused because linking not done
gcc: error:  -DZEND_COMPILE_DL_EXT=1: linker input file not found: No such file or directory
make: *** [Makefile:206: apc.lo] Error 1
checking pkg-config is at least version 0.9.0... yes
error: builder for '/nix/store/dh7rkk42hyjb48c41yimyyr6cy0y8x1x-php-apcu-5.1.23.drv' failed with exit code 2;
       last 10 log lines:
       > configure: creating ./config.status
       > config.status: creating config.h
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash EXTENSION_DIR=\$\(out\)/lib/php/extensions phpincludedir=\$\(dev\)/include
       > /nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/main -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/TSRM -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/Zend -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/ext -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   \ -DZEND_COMPILE_DL_EXT=1 -c /build/source/apc.c -o apc.lo  -MMD -MF apc.dep -MT apc.lo
       > mkdir .libs
       >  gcc -I. -I/build/source -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/main -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/TSRM -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/Zend -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/ext -I/nix/store/lkcbqnwg5sh196yjiry3h6nwnvbwyqgf-php-8.4.1-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE " -DZEND_COMPILE_DL_EXT=1" -c /build/source/apc.c -MMD -MF apc.dep -MT apc.lo  -fPIC -DPIC -o .libs/apc.o
       > gcc: warning:  -DZEND_COMPILE_DL_EXT=1: linker input file unused because linking not done
       > gcc: error:  -DZEND_COMPILE_DL_EXT=1: linker input file not found: No such file or directory
       > make: *** [Makefile:206: apc.lo] Error 1
       For full logs, run 'nix-store -l /nix/store/dh7rkk42hyjb48c41yimyyr6cy0y8x1x-php-apcu-5.1.23.drv'.
```
