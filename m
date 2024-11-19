From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openslide: unable to cross-compile (24.11)
Date: Tue, 19 Nov 2024 17:27:12 +0000
Message-ID: <357338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357338
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The build fails when cross-compiling for aarch64.
```
error: builder for '/nix/store/snnxn0j7lsnyagc5a1cx50kzd1dad0sp-openslide-aarch64-unknown-linux-gnu-4.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > mesonConfigurePhase flags: --prefix=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0 --libdir=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0/lib --libexecdir=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0/libexec --bindir=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0/bin --sbindir=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0/sbin --includedir=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0/include --mandir=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0/share/man --infodir=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0/share/info --localedir=/nix/store/jsa3h87n0shwnw2f8wbcgy5pxnf8r76x-openslide-aarch64-unknown-linux-gnu-4.0.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain --cross-file=/nix/store/iv4iygkdy52b8vawy0b5aqxi7lpk7afy-cross-file.conf
       > The Meson build system
       > Version: 1.6.0
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: cross build
       > Project name: openslide
       > Project version: 4.0.0
       > C compiler for the host machine: aarch64-unknown-linux-gnu-gcc (gcc 13.3.0 "aarch64-unknown-linux-gnu-gcc (GCC) 13.3.0")
       > C linker for the host machine: aarch64-unknown-linux-gnu-gcc ld.bfd 2.43.1
       > Compiler for language c for the build machine not found.
       > Build machine cpu family: x86_64
       > Build machine cpu: x86_64
       > Host machine cpu family: aarch64
       > Host machine cpu: aarch64
       > Target machine cpu family: aarch64
       > Target machine cpu: aarch64
       >
       > meson.build:48:18: ERROR: Tried to access compiler for language "c", not specified for build machine.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/snnxn0j7lsnyagc5a1cx50kzd1dad0sp-openslide-aarch64-unknown-linux-gnu-4.0.0.drv'.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build .#pkgsCross.aarch64-multiplatform.openslide`

## Expected behavior

## Screenshots

## Additional context

## Metadata
```
copying path '/nix/store/6c7dwicl4jn20bg2zh0sbkpnlfpplsh8-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7-300.fc41.x86_64, Fedora Linux, 41.20241117.0 (Sway Atomic), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jordan/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lknx1arna0x37dg61ixsjbdlwcy9dvld-lix-2.91.1/share`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`
```
## Notify maintainers

@lromor

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357338
