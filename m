From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darling: fix build
Date: Sat, 07 Sep 2024 15:21:52 +0000
Message-ID: <340323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340323
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from upstream commit fixing build error: https://github.com/darlinghq/darling/commit/f46eb721c11d32addd807f092f4b3a6ea515bb6d
- add postPatch removing 500MB of dependency test files to get under Hydra output limit

## Description of changes

Currently build fails with:
```text
[208/25908] Building C object src/external/xnu/darling/src/libsystem_kernel/emulation/linux/CMakeFiles/emulation.dir/signal/mach_excUser.c.o
FAILED: src/external/xnu/darling/src/libsystem_kernel/emulation/linux/CMakeFiles/emulation.dir/signal/mach_excUser.c.o
/nix/store/xn5ibpsl0g3gc99pdghdpwa527gnp72j-cc-wrapper-bypass/bin/clang -DBSDTHREAD_WRAP_LINUX_PTHREAD -DDARLING -DDARWIN -DEMULATED_OSPRODUCTVERSION=\
"11.7.4\" -DEMULATED_OSVERSION=\"20G1120\" -DEMULATED_RELEASE=\"20.6.0\" -DEMULATED_SYSNAME=\"Darwin\" -DEMULATED_VERSION="\"Darwin Kernel Version 20.6.0\"" -DPLATFORM_MacOSX -DTARGET_OS_MAC=1 -D_DARWIN_C_SOURCE -D_POSIX_C_SOURCE -D__APPLE__ -D__DYNAMIC__ -D__MACH__ -I/build/source/build/src/include -I/build/source/src/include -I/build/source/basic-headers -I/build/source/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include -I/build/source/build/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include -I/build/source/framework-include -I/build/source/framework-private-include -I/build/source/src/external/lkm/include -I/build/source/src/libDiagnosticMessagesClient/include -I/build/source/src/libMobileGestalt/include -I/build/source/src/lib/include -I/build/source/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/libxml2 -I/build/source/build/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/libxml2 -I/build/source/src/external/xnu/darling/src/libsystem_kernel -I/build/source/src/external/xnu/darling/src/libsystem_kernel/emulation/linux -I/build/source/build/src/startup -I/build/source/build/src/external/xnu/darling/src/libsystem_kernel/libsyscall -I/build/source/build/src/external/xnu/darling/src/libsystem_kernel/emulation/linux -I/build/source/build/src/external/darlingserver/include -I/build/source/src/external/darlingserver/include -I/build/source/src/libsimple/include -isystem /nix/store/jp7haqy22790sirigbjlfr10m170a7sy-clang-wrapper-18.1.8/resource-root/include -Wno-nullability-completeness -Wno-deprecated-declarations -Wno-availability -Wno-expansion-to-defined -Wno-elaborated-enum-base -Wno-undef-prefix -mmacosx-version-min=11.0 -std=gnu99 -fvisibility=hidden -fPIC -fno-builtin -ggdb -Wno-int-conversion -Wno-compare-distinct-pointer-types   -target x86_64-apple-darwin20  -B /build/source/build/src/external/cctools-port/cctools/misc/ -arch x86_64 -B /build/source/build/src/external/cctools-port/cctools/misc/ -arch x86_64 -MD -MT src/external/xnu/darling/src/libsystem_kernel/emulation/linux/CMakeFiles/emulation.dir/signal/mach_excUser.c.o -MF src/external/xnu/darling/src/libsystem_kernel/emulation/linux/CMakeFiles/emulation.dir/signal/mach_excUser.c.o.d -o src/external/xnu/darling/src/libsystem_kernel/emulation/linux/CMakeFiles/emulation.dir/signal/mach_excUser.c.o -c /build/source/build/src/external/xnu/darling/src/libsystem_kernel/emulation/linux/signal/mach_excUser.c
clang: error: no such file or directory: '/build/source/build/src/external/xnu/darling/src/libsystem_kernel/emulation/linux/signal/mach_excUser.c'
clang: error: no input files
```
Upstream issue:
https://github.com/darlinghq/darling/issues/1511
Commit fixing it:
https://github.com/darlinghq/darling/commit/f46eb721c11d32addd807f092f4b3a6ea515bb6d
(could not find more information upstream)

---

On Hydra package and test does not build because of "Output limit exceeded".
Fixes build of `darling` (fails since `2023-11-17`):
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.darling.x86_64-linux
https://hydra.nixos.org/build/271165242

Fixes build of `nixosTests.darling` (fails since `2023-11-16`):
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.darling.x86_64-linux
https://hydra.nixos.org/build/271653953

Size of `src` without postPatch (3512428168 ~3.3GB) exceeds output limit on Hydra (3421225472):
```text
nix path-info /nix/store/rr9zmigbyykmbb9ym3h00dizhc2b72wy-source --size
/nix/store/rr9zmigbyykmbb9ym3h00dizhc2b72wy-source       3512428168
---
/nix/store/rr9zmigbyykmbb9ym3h00dizhc2b72wy-source         3.3G
---
226M    /nix/store/rr9zmigbyykmbb9ym3h00dizhc2b72wy-source/src/external/openjdk/test
151M    /nix/store/rr9zmigbyykmbb9ym3h00dizhc2b72wy-source/src/external/libmalloc/tests
148M    /nix/store/rr9zmigbyykmbb9ym3h00dizhc2b72wy-source/src/external/libarchive/libarchive/tar/test
```
Size after (2952729928 ~2.7GB):
```text
nix path-info --size /nix/store/7kphcplf824css0nvbsahahgi1vp0g7l-source
/nix/store/7kphcplf824css0nvbsahahgi1vp0g7l-source       2952729928
---
/nix/store/7kphcplf824css0nvbsahahgi1vp0g7l-source         2.7G
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340323
base-commit: d1f2bc29317e05baea8db6379766a3b334f373ed
