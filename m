From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: botan3 (aarch64-darwin)
Date: Thu, 07 Nov 2024 10:44:37 +0000
Message-ID: <354200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354200
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *botan3* on aarch64-darwin

### Build log
```console
$ nix build 'nixpkgs#botan3'
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'botan-3.6.1'
         whose name attribute is located at /nix/store/np74wqp8a8jzss4z38ch34mmivl6id9k-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'botan-3.6.1'
         at /nix/store/np74wqp8a8jzss4z38ch34mmivl6id9k-source/pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘jitterentropy-3.6.0’ in /nix/store/np74wqp8a8jzss4z38ch34mmivl6id9k-source/pkgs/development/libraries/jitterentropy/default.nix:27 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```
With `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`:
```console
$ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
$ nix build 'nixpkgs#botan3' --impure
error: builder for '/nix/store/lx9gxlr7jh4nd7p5i1nx0l3d8jyqmmyn-jitterentropy-3.6.0.drv' failed with exit code 2;
       last 25 log lines:
       >         ^
       > 1 warning generated.
       > In file included from src/jitterentropy-base.c:33:
       > In file included from src/jitterentropy-gcd.h:23:
       > In file included from src/jitterentropy-internal.h:45:
       > In file included from ./jitterentropy.h:148:
       > ./jitterentropy-base-user.h:125:9: warning: extension used [-Wlanguage-extension-token]
       >         asm volatile("mrs %0, cntvct_el0" : "=r" (ctr_val));
       >         ^
       > 1 warning generated.
       > In file included from src/jitterentropy-timer.c:22:
       > In file included from src/jitterentropy-timer.h:23:
       > In file included from src/jitterentropy-internal.h:45:
       > In file included from ./jitterentropy.h:148:
       > ./jitterentropy-base-user.h:125:9: warning: extension used [-Wlanguage-extension-token]
       >         asm volatile("mrs %0, cntvct_el0" : "=r" (ctr_val));
       >         ^
       > 1 warning generated.
       > 1 warning generated.
       > 1 warning generated.
       > clang -shared -Wl,-soname,libjitterentropy.so.3 -o libjitterentropy.so.3.6.0 jitterentropy-base.o jitterentropy-gcd.o jitterentropy-health.o jitterentropy-noise.o jitterentropy-sha3.o jitterentropy-timer.o -Wl,-z,relro,-z,now -lpthread  -lrt
       > ar rcs libjitterentropy.a jitterentropy-base.o jitterentropy-gcd.o jitterentropy-health.o jitterentropy-noise.o jitterentropy-sha3.o jitterentropy-timer.o
       > ld: unknown option: -soname
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [Makefile:69: libjitterentropy.so.3.6.0] Error 1
       For full logs, run 'nix log /nix/store/lx9gxlr7jh4nd7p5i1nx0l3d8jyqmmyn-jitterentropy-3.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/1k3rh1yh19wb7gpnzqhinqsrxspdwvyr-botan-3.6.1.drv' failed to build
```
### Additional context

`jitterentropy` dependency was added in https://github.com/NixOS/nixpkgs/commit/3d69d435ba19175a76d733c96ad09a2f93483e95

### Notify maintainers

@7c6f434c
@thillux

### Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/np74wqp8a8jzss4z38ch34mmivl6id9k-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354200
