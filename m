From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cups-bjnp
Date: Mon, 06 Jan 2025 20:34:55 +0000
Message-ID: <371546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371546
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build _unstable_ with `services.printing.drivers = [ pkgs.cups-bjnp ];`

## Build log

Build Log
```
error: builder for '/nix/store/6dmp62dkk4xzfav9m9bc26b3qfqlps9k-cups-bjnp-1.2.2.drv' failed with exit code 2;
       last 25 log lines:
       > gcc -DHAVE_CONFIG_H -I.    -Wall -Werror  -g -O2 -c -o bjnp-bjnp-debug.o `test -f 'bjnp-debug.c' || echo './'`bjnp-debug.c
       > bjnp-debug.c: In function 'bjnp_debug':
       > bjnp-debug.c:207:7: warning: 'ftime' is deprecated: Use gettimeofday or clock_gettime instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
       >   207 |       ftime (&timebuf);
       >       |       ^~~~~
       > In file included from bjnp-debug.c:22:
       > /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/sys/timeb.h:29:12: note: declared here
       >    29 | extern int ftime (struct timeb *__timebuf)
       >       |            ^~~~~
       > bjnp-debug.c: In function 'bjnp_set_debug_level':
       > bjnp-debug.c:231:3: warning: 'ftime' is deprecated: Use gettimeofday or clock_gettime instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
       >   231 |   ftime (&timebuf);
       >       |   ^~~~~
       > /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/sys/timeb.h:29:12: note: declared here
       >    29 | extern int ftime (struct timeb *__timebuf)
       >       |            ^~~~~
       > gcc -DHAVE_CONFIG_H -I.    -Wall -Werror  -g -O2 -c -o bjnp-bjnp-utils.o `test -f 'bjnp-utils.c' || echo './'`bjnp-utils.c
       > bjnp-utils.c: In function 'get_address_info':
       > bjnp-utils.c:90:8: error: unused variable 'tmp_addr' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Werror=unused-variable8;;]
       >    90 |   char tmp_addr[BJNP_HOST_MAX];
       >       |        ^~~~~~~~
       > cc1: all warnings being treated as errors
       > make[1]: *** [Makefile:482: bjnp-bjnp-utils.o] Error 1
       > make[1]: Leaving directory '/build/cups-bjnp-1.2.2'
       > make: *** [Makefile:293: all] Error 2
       For full logs, run 'nix log /nix/store/6dmp62dkk4xzfav9m9bc26b3qfqlps9k-cups-bjnp-1.2.2.drv'.
error: 1 dependencies of derivation '/nix/store/ivilqncpp8aizvyvlkkkyllgd4hmy4fx-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m2r5spz27hfvzrn6ffqns0fr6gjjbzjj-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5jbzpx5myg8sw5y13imrn847x8g84gjx-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jks966igvcs93s5rc20cnlz92zz601g4-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g8gydp75l9pmda8zcq7c1xq4gpznpcy2-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gbv7cx7zm6lwdag9knmplvf2vk88sbdc-nixos-system-lcars-25.05.20250104.8f3e1f8.drv' failed to build
```
## Metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`
```
## Notify maintainers

_"This package has no maintainers. If you find it useful, please consider becoming a maintainer!"_ Can't :cry:
(last commit by @infinisil )

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371546
