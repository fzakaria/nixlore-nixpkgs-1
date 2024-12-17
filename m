From: "phozzy" <phozzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: EVDI
Date: Tue, 17 Dec 2024 13:39:43 +0000
Message-ID: <365907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365907
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add the following line to your configuration:
```
  services.xserver.videoDrivers = [
    "displaylink"
    "modesetting"
    "nvidia"
  ];
```
## Build log

Build Log
```
error: builder for '/nix/store/pxlvaf9f3bwgca0c4i2cirnv1jw0j6h0-evdi-1.14.7.drv' failed with exit code 2;
       last 25 log lines:
       >       |                                           ^
       > In file included from /nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/include/linux/swap.h:13:
       > /nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/include/linux/pagemap.h: In function 'mapping_set_folio_order_range':
       > /nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/include/linux/pagemap.h:415:17: warning: comparison of integer expressions of different signedness: 'unsigned int' and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare8;;]
       >   415 |         if (min > MAX_PAGECACHE_ORDER)
       >       |                 ^
       > /nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/include/linux/pagemap.h:418:17: warning: comparison of integer expressions of different signedness: 'unsigned int' and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare8;;]
       >   418 |         if (max > MAX_PAGECACHE_ORDER)
       >       |                 ^
       > make[4]: *** [/nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/scripts/Makefile.build:229: /build/source/module/evdi_modeset.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > /nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/include/linux/pagemap.h: In function 'folio_contains':
       > /nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/include/linux/pagemap.h:958:43: warning: comparison of integer expressions of different signedness: 'long unsigned int' and 'long int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare8;;]
       >   958 |         return index - folio_index(folio) < folio_nr_pages(folio);
       >       |                                           ^
       > make[3]: *** [/nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/Makefile:1937: /build/source/module] Error 2
       > make[2]: *** [/nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/Makefile:224: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/build'
       > make[1]: *** [Makefile:87: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       > make: *** Waiting for unfinished jobs....
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > make[1]: Leaving directory '/build/source/pyevdi'
```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`
```
## Notify maintainers

No idea from which part of the code does this come from. @abbradar I saw someone mentioning you in a similar issue. Sorry if I bother you wrongly.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365907
