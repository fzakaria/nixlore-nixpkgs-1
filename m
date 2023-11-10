From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] python311Packages.shiboken2: use llvmPackages_15 since pyside2 only supports libclang<16
Date: Fri, 10 Nov 2023 02:41:14 +0000
Message-ID: <266574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266574
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes broken pyside2 build: https://hydra.nixos.org/build/239892291

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### nixpkgs-review

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- tumpa
- tumpa.dist

  2 packages failed to build: (broken on master, unrelated to this PR)

- cutter
- cutterPlugins.rz-ghidra

  26 packages built:

- freecad
- napari (python311Packages.napari)
- napari.dist (python311Packages.napari.dist)
- natron
- onionshare-gui
- onionshare-gui.dist
- patray
- patray.dist
- python310Packages.magicgui
- python310Packages.magicgui.dist
- python310Packages.napari
- python310Packages.napari-npe2
- python310Packages.napari-npe2.dist
- python310Packages.napari.dist
- python310Packages.pyside2
- python310Packages.pyside2-tools
- python310Packages.shiboken2
- python311Packages.magicgui
- python311Packages.magicgui.dist
- python311Packages.napari-npe2
- python311Packages.napari-npe2.dist
- python311Packages.pyside2
- python311Packages.pyside2-tools
- python311Packages.shiboken2
- renderdoc
- sl1-to-photon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266574
base-commit: 3f616fad02c82853a8e6e3cf8fd3aea95945f70e
