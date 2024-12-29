From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.audiotube
Date: Sun, 29 Dec 2024 11:49:40 +0000
Message-ID: <369089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369089
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Using nixos-unstable channel to update and rebuild nixos;
2. build *kdePackages.audiotube*;
3. nixos-rebuild --update fails with error on log

## Build log

Build Log
```
(...)
checking for dlfcn.h... yes
checking for unistd.h... yes
checking for objdir... .libs
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc static flag -static works... no
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
-- Found YTMusicAPI: /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3.12 (found suitable version "1.8.2", minimum required is "1.0.2")
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
CMake Error at CMakeLists.txt:52 (message):
  QtMultimedia gstreamer backend not found.  AudioTube only works with the
  gstreamer backend.

-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/bxwrgrf71m924s0phsq8cj2l89609chl-audiotube-24.12.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/gncqfb5crbhjqabc8zwn61gh0cs4prrk-system-path.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-hplip-3.24.4.drv-3/build/hplip-3.24.4"': Directory not empty
error (ignored): error: cannot unlink '"/tmp/nix-build-hplip-3.24.4.drv-4/build/hplip-3.24.4"': Directory not empty
error: 1 dependencies of derivation '/nix/store/279lxd9h7r39hsc88sbn8gpl8lnmimp0-nixos-system-asus-pn50-25.05beta729082.634fd4680144.drv' failed to build
```
## Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05beta724962.d70bd19e0a38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos, nixos-2411-24.11, nixos-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers
@ilya-fedin
@LunNova
@mjm
@NickCao
@ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369089
