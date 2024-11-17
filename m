From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro.citra.src
Date: Sun, 17 Nov 2024 12:28:38 +0000
Message-ID: <356701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356701
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `libretro.citra.src`

## Build log

Build Log
Multiple submodule fetch failures, e.g.:
```
Cloning into '/nix/store/607q4hrwwbawqlslbw21agvzff41pz2q-source/externals/dynarmic'...
fatal: could not read Username for 'https://github.com': No such device or address
fatal: clone of 'https://github.com/citra-emu/dynarmic.git' into submodule path '/nix/store/607q4hrwwbawqlslbw21agvzff41pz2q-source/externals/dynarmic' failed
Failed to clone 'externals/dynarmic' a second time, aborting
```
```
Cloning into '/nix/store/607q4hrwwbawqlslbw21agvzff41pz2q-source/externals/libressl'...
fatal: could not read Username for 'https://github.com': No such device or address
fatal: clone of 'https://github.com/citra-emu/ext-libressl-portable.git' into submodule path '/nix/store/607q4hrwwbawqlslbw21agvzff41pz2q-source/externals/libressl' failed
Failed to clone 'externals/libressl' a second time, aborting
```
```
Cloning into '/nix/store/607q4hrwwbawqlslbw21agvzff41pz2q-source/externals/soundtouch'...
fatal: could not read Username for 'https://github.com': No such device or address
fatal: clone of 'https://github.com/citra-emu/ext-soundtouch.git' into submodule path '/nix/store/607q4hrwwbawqlslbw21agvzff41pz2q-source/externals/soundtouch' failed
Failed to clone 'externals/soundtouch' a second time, aborting
```
## Additional context

This blocks building reverse dependencies like `retroarchFull`

It happens because the upstream revision requested from https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/emulators/retroarch/hashes.json#L198 links to nonexisting submodules:

https://github.com/libretro/citra/blob/2d67658e85de4767c0eefeb2829d710401c5c802/.gitmodules#L9

https://github.com/libretro/citra/blob/2d67658e85de4767c0eefeb2829d710401c5c802/.gitmodules#L15

https://github.com/libretro/citra/blob/2d67658e85de4767c0eefeb2829d710401c5c802/.gitmodules#L33

## Metadata

This does not depend on the local `nixpkgs` setup as long as it contains the `hashes.json` file pointing to broken revision.

## Notify maintainers

@thiagokokada @aanderse @edwtjo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356701
