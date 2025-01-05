From: "tuftman-0" <tuftman-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kak-tree-sitter
Date: Sun, 05 Jan 2025 15:25:19 +0000
Message-ID: <371152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371152
X-GitHub-Login: tuftman-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run latest nixOS unstable
2. have kak-tree-sitter in  environment.systemPackages section of configuration.nix
3. dependancy tinycc fails to build
4. kak-tree-sitter fails to build

## Build log
```nix
building the system configuration...
[2/0/16 built] building tcc-0.9.27-unstable-2022-07-15 (buildPhase): gcc -o riscv64-tcc.o -c tcc.c -DTCC_TARGET_RISCV64 -DTCC_LIBTCC1="\"riscv64-libtcc1.a\""       -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare[2/0/16 built] building tcc-0.9.27-unstable-2022-07-15 (buildPhase): gcc -o riscv64-tcc.o -c tcc.c -DTCC_TARGET_RISCV64 -DTCC_LIBTCC1="\"riscv64-libtcc1.a\""       -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compareerror: builder for '/nix/store/p3g94ylpq5ipx6s8zjwccm9w0vyqnz98-tcc-0.9.27-unstable-2022-07-15.drv' failed with exit code 2;
       last 25 log lines:
       >       |      ^~
       > tcctest.c: At top level:
       > tcctest.c:1479:1: error: return type defaults to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
       >  1479 | kr_func1(a, b)
       >       | ^~~~~~~~
       > tcctest.c: In function 'kr_func1':
       > tcctest.c:1479:1: error: type of 'a' defaults to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
       > tcctest.c:1479:1: error: type of 'b' defaults to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
       > tcctest.c: In function 'kr_func2':
       > tcctest.c:1484:5: error: type of 'a' defaults to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
       >  1484 | int kr_func2(a, b)
       >       |     ^~~~~~~~
       > tcctest.c:1484:5: error: type of 'b' defaults to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
       > tcctest.c: At top level:
       > tcctest.c:1489:1: error: return type defaults to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
       >  1489 | kr_test()
       >       | ^~~~~~~
       > tcctest.c: In function 'c99_bool_test':
       > tcctest.c:2024:12: error: type defaults to 'int' in type name [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
       >  2024 |            sizeof((volatile)a ? b : b2));
       >       |            ^~~~~~
       > make[2]: *** [Makefile:109: test.ref] Error 1
       > make[1]: *** [Makefile:83: all] Error 2
       > make[1]: Leaving directory '/build/source/tests'
       > make: *** [Makefile:429: test] Error 2
       For full logs, run 'nix log /nix/store/p3g94ylpq5ipx6s8zjwccm9w0vyqnz98-tcc-0.9.27-unstable-2022-07-15.drv'.
error: 1 dependencies of derivation '/nix/store/kin8i2zqvhwpy35kdhxbmw6k28m6snlm-kak-tree-sitter-1.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wav48glz1v59m9jwa3z0rp7i04bd135g-system-path.drv' failed to build
[1/0/13 built (1 failed)] building idea-community-2024.3.1.tar.gz (buildPhase): resolve project dependencierror (ignored): error: cannot unlink '"/tmp/nix-build-idea-community-2024.3.1.tar.gz.drv-5/build"': Directory not empty
error: 1 dependencies of derivation '/nix/store/vf3pa0a5vx41wr2z67x4gfwyp9cy5z4h-nixos-system-nixos-25.05.20250102.6df2492.drv' failed to build
```
Build Log

## Additional context

I've tried installing kak-tree-sitter using `nix-shell -p kak-tree-sitter` and that works and I think it's the same version
I've tried installing tinycc using `nix-shell -p tinycc` and that works
It seems to fail when compiling for some other architectures that aren't my system architecture, but most of them are fine.

sorry I'm fairly new to nix stuff

here are some observations of the process that stood out to me
1. it seems weird that it's compiling for other architectures at all.
2. it seems weird that it's having to compile at all since tinycc of the same version exists and can be installed and run in a nix-shell on my system.
I'm looking into whether there are issues with my config

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 25.05 (Warbler), 25.05.20241207.22c3f2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/avxvalb7xf8x4avmrbcvn1vr5yy46kxs-source`

## Notify maintainers

@lelgenio

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371152
