From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsCross.loongarch64-linux.stdenv` broken
Date: Mon, 10 Feb 2025 13:44:51 +0000
Message-ID: <380901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380901
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

`nix build github:nixos/nixpkgs/nixos-24.11#pkgsCross.loongarch64-linux.stdenv`
^ nixos-24.11 builds fine.

Any newer branch eg.: nixpkgs-unstable, nixos-unstable - unable to build stdenv.
https://github.com/NixOS/nixpkgs/pull/356812

### Steps to reproduce

```
$ nix build github:nixos/nixpkgs/nixos-unstable#pkgsCross.loongarch64-linux.stdenv

error: builder for '/nix/store/xi077blkyfqzwilmxr3c7dj4f4rzfliz-libgcc-loongarch64-unknown-linux-gnu-14-20241116.drv' failed with exit code 2;
       last 25 log lines:
       > multidirs=
       > with_multisubdir=
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/ck4s3x3jvml21zpny04xg7fbi8qpxjax-bash-5.2p37/bin/bash MULTIBUILDTOP:=../
       > # If this is the top-level multilib, build all the other
       > # multilibs.
       > make[1]: Entering directory '/build/build/gcc/loongarch64-unknown-linux-gnu/libgcc'
       > make[1]: Leaving directory '/build/build/gcc/loongarch64-unknown-linux-gnu/libgcc'
       > ln -s /build/gcc-14-20241116/libgcc/enable-execute-stack-empty.c enable-execute-stack.c
       > ln -s /build/gcc-14-20241116/libgcc/unwind-generic.h unwind.h
       > ln -s /build/gcc-14-20241116/libgcc/config/loongarch/linux-unwind.h md-unwind-support.h
       > ln -s /build/gcc-14-20241116/libgcc/config/loongarch/sfp-machine.h sfp-machine.h
       > ln -s /build/gcc-14-20241116/libgcc/gthr-single.h gthr-default.h
       > DEFINES='' HEADERS='' \
       >      /build/gcc-14-20241116/libgcc/mkheader.sh > tmp-libgcc_tm.h
       > /nix/store/ck4s3x3jvml21zpny04xg7fbi8qpxjax-bash-5.2p37/bin/bash /build/gcc-14-20241116/libgcc/../move-if-change tmp-libgcc_tm.h libgcc_tm.h
       > echo timestamp > libgcc_tm.stamp
       > /nix/store/npg5w25q61syn3k9pv990g9nvi0q73fi-loongarch64-unknown-linux-gnu-nolibc-gcc-wrapper-14-20241116/bin/loongarch64-unknown-linux-gnu-gcc -g -O2 -O2  -DIN_GCC -DCROSS_DIRECTORY_STRUCTURE  -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include  -fpic -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector  -fpic -I. -I. -I../../.././gcc -I/build/gcc-14-20241116/libgcc -I/build/gcc-14-20241116/libgcc/. -I/build/gcc-14-20241116/libgcc/../gcc -I/build/gcc-14-20241116/libgcc/../include  -DHAVE_CC_TLS   -o _muldi3.o -MT _muldi3.o -MD -MP -MF _muldi3.dep -DL_muldi3 -c /build/gcc-14-20241116/libgcc/libgcc2.c -fvisibility=hidden -DHIDE_EXPORTS
       > In file included from ../../.././gcc/tm.h:62,
       >                  from /build/gcc-14-20241116/libgcc/libgcc2.c:29:
       > /build/gcc-14-20241116/libgcc/../gcc/config/loongarch/loongarch-driver.h:96:10: fatal error: loongarch-multilib.h: No such file or directory
       >    96 | #include "loongarch-multilib.h"
       >       |          ^~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:508: _muldi3.o] Error 1
       For full logs, run 'nix-store -l /nix/store/xi077blkyfqzwilmxr3c7dj4f4rzfliz-libgcc-loongarch64-unknown-linux-gnu-14-20241116.drv'.
error: 1 dependencies of derivation '/nix/store/571fvi6z5whl6va59f0a193l1jqapwak-glibc-loongarch64-unknown-linux-gnu-2.40-66.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zclv9nm0905xa2qaycg74xrcivvx547f-loongarch64-unknown-linux-gnu-gcc-wrapper-14-20241116.drv' failed to build
error: 1 dependencies of derivation '/nix/store/djwqv3cnc4hga0s9f1fnrzmkcm1nlw7v-stdenv-linux.drv' failed to build
```

### Expected behaviour

It should not fail.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.10-orbstack-00297-gf8f6e015b993, NixOS, 24.11 (Vicuna), 24.11.713321.6a3ae7a5a12f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11.713321.6a3ae7a5a12f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@trofi @wegank 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380901
