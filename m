From: "badboy" <badboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mpc for *-darwin
Date: Tue, 12 Nov 2024 19:33:41 +0000
Message-ID: <355495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355495
X-GitHub-Login: badboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build latest *mpc*

### Build log
```
Running phase: unpackPhase
unpacking source archive /nix/store/ngjdci7g2jhfvl9v9vhj8983nmqfwsiz-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35 --libdir=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35/lib --libexecdir=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35/libexec --bindir=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35/bin --sbindir=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35/sbin --includedir=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35/include --mandir=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35/share/man --infodir=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35/share/info --localedir=/nix/store/f2v1lkl91m62mnhxw4gl5qk2gk0n7c9x-mpc-0.35/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.5.2
Source dir: /private/tmp/nix-build-mpc-0.35.drv-0/source
Build dir: /private/tmp/nix-build-mpc-0.35.drv-0/source/build
Build type: native build
Project name: mpc
Project version: 0.35
C compiler for the host machine: clang (clang 16.0.6 "clang version 16.0.6")
C linker for the host machine: clang ld64 951.9
Host machine cpu family: aarch64
Host machine cpu: aarch64
Checking for function "strndup" : YES 
Checking for function "iconv" : NO 

meson.build:31:2: ERROR: Problem encountered: iconv() not available
```
### Additional context

Updated in https://github.com/NixOS/nixpkgs/pull/347387
Hydra failure for aarch64-darwin: https://hydra.nixos.org/build/277151066
Same for x86_64-darwin.

I'm able to build the package by setting:
```
mesonAutoFeatures  = "auto";
```
which still results in:
```
Checking for function "iconv" : NO
```
but continues the meson setup and build then.

### Notify maintainers

@AndersonTorres

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355495
