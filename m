From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libdbiDrivers
Date: Sat, 28 Dec 2024 00:25:16 +0000
Message-ID: <368679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368679
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *libdbiDrivers*

## Build log

Build Log
```
error: builder for '/nix/store/0wga4r6v1h5ykciq8ldl3g8w1n26dvw0-libdbi-drivers-0.9.0.drv' failed with exit code 2;
       last 25 log lines:
       > Making all in db2
       > make[3]: Entering directory '/build/libdbi-drivers-0.9.0/drivers/db2'
       > make[3]: Nothing to be done for 'all'.
       > make[3]: Leaving directory '/build/libdbi-drivers-0.9.0/drivers/db2'
       > make[3]: Entering directory '/build/libdbi-drivers-0.9.0/drivers'
       > make[3]: Nothing to be done for 'all-am'.
       > make[3]: Leaving directory '/build/libdbi-drivers-0.9.0/drivers'
       > make[2]: Leaving directory '/build/libdbi-drivers-0.9.0/drivers'
       > Making all in tests
       > make[2]: Entering directory '/build/libdbi-drivers-0.9.0/tests'
       > Making all in cgreen
       > make[3]: Entering directory '/build/libdbi-drivers-0.9.0/tests/cgreen'
       > gcc -DHAVE_CONFIG_H -I. -I../.. -Iinclude    -std=gnu99  -c -o unit.o `test -f 'src/unit.c' || echo './'`src/unit.c
       > src/unit.c: In function 'wait_for_child_process':
       > src/unit.c:229:5: error: implicit declaration of function 'wait'; did you mean 'want'? [-Wimplicit-function-declaration]
       >   229 |     wait(&status);
       >       |     ^~~~
       >       |     want
       > make[3]: *** [Makefile:360: unit.o] Error 1
       > make[3]: Leaving directory '/build/libdbi-drivers-0.9.0/tests/cgreen'
       > make[2]: *** [Makefile:443: all-recursive] Error 1
       > make[2]: Leaving directory '/build/libdbi-drivers-0.9.0/tests'
       > make[1]: *** [Makefile:380: all-recursive] Error 1
       > make[1]: Leaving directory '/build/libdbi-drivers-0.9.0'
       > make: *** [Makefile:309: all] Error 2
       For full logs, run 'nix log /nix/store/0wga4r6v1h5ykciq8ldl3g8w1n26dvw0-libdbi-drivers-0.9.0.drv'.
```
## Additional context

Found while compiling gnucash.

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1`

## Notify maintainers

@nevivurn (Pinging from gnucash maintainers)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368679
