From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.{shiboken6,pyside6}: 6.5.2 -> 6.6.0
Date: Tue, 07 Nov 2023 03:02:47 +0000
Message-ID: <265987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265987
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Upstream started hardcoding `/bin/bash` in [`4685aca4f`](https://code.qt.io/cgit/pyside/pyside-setup.git/commit/sources/shiboken6/cmake/ShibokenHelpers.cmake?h=6.6&id=4685aca4fc09db54b21814c7e70b62d4689bdccb) so this rewrites that in a `postPatch`

Upstream also requires setuptools now in [`709c3f0b8`](https://code.qt.io/cgit/pyside/pyside-setup.git/commit/build_scripts/utils.py?id=709c3f0b8a7a597e531506d6024ead26b3a8f08a) and no longer falls back on distutils, so this adds the `setuptools` package to the python interpreter used for build

This also pulls in [`6abde77c3`](https://code.qt.io/cgit/pyside/pyside-setup.git/commit/?h=6.6&id=6abde77c3df60ccac25089660df5797de7f6e68c) since it seems to fix a regression in `--include-paths` argument parsing in shiboken6 that some dependents need

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## nixpkgs-review

Result of `nixpkgs-review pr 265987` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built:

- comic-mandown
- comic-mandown.dist
- normcap
- normcap.dist
- onedrivegui
- onedrivegui.dist
- python310Packages.pyside6
- python310Packages.shiboken6
- python311Packages.pyside6
- python311Packages.shiboken6
- retool
- retool.dist
- smb3-foundry
- streamdeck-ui
- streamdeck-ui.dist
- syncplay

Result of `nixpkgs-review pr 265987` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built:

- comic-mandown
- comic-mandown.dist
- normcap
- normcap.dist
- onedrivegui
- onedrivegui.dist
- python310Packages.pyside6
- python310Packages.shiboken6
- python311Packages.pyside6
- python311Packages.shiboken6
- retool
- retool.dist
- smb3-foundry
- streamdeck-ui
- streamdeck-ui.dist
- syncplay

Result of `nixpkgs-review pr 265987` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- comic-mandown
- comic-mandown.dist
- normcap
- normcap.dist
- python310Packages.pyside6
- python310Packages.shiboken6
- python311Packages.pyside6
- python311Packages.shiboken6
- retool
- retool.dist
- smb3-foundry
- syncplay

Result of `nixpkgs-review pr 265987` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- comic-mandown
- comic-mandown.dist
- normcap
- normcap.dist
- python310Packages.pyside6
- python310Packages.shiboken6
- python311Packages.pyside6
- python311Packages.shiboken6
- retool
- retool.dist
- smb3-foundry
- syncplay

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265987
base-commit: 61ef31b74852bb4e5ff9ec50ded519319e2982ca
