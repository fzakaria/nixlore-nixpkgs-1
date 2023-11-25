From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] augeas: 1.12.0 -> 1.14.1; fix darwin build
Date: Sat, 25 Nov 2023 10:44:16 +0000
Message-ID: <269839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use github source, enable tests, split output

updated python wrapper. needed libxm2 c library was shadowed by the python version so needed to get it from pkgs.libxml2.

https://github.com/hercules-team/augeas/releases/tag/release-1.14.1
https://github.com/hercules-team/augeas/compare/release-1.12.0...release-1.14.1

python:
https://github.com/hercules-team/python-augeas/releases/tag/v1.2.0
https://github.com/hercules-team/python-augeas/compare/v1.1.0...v1.2.0

ZHF: #265948
https://hydra.nixos.org/build/241949426

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- augeas
- augeas.dev
- autofs5
- diffoscope
- diffoscope.dist
- diffoscope.man
- freeipa
- guestfs-tools
- libguestfs
- libguestfs-with-appliance
- mgmt
- python310Packages.augeas
- python310Packages.augeas.dist
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python311Packages.augeas
- python311Packages.augeas.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- sssd
- vagrant

<hr>

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- augeas
- augeas.dev
- mgmt
- python310Packages.augeas
- python310Packages.augeas.dist
- python311Packages.augeas
- python311Packages.augeas.dist

## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269839
base-commit: 18349c881d32f41fbcba2518ecd365ceb022207d
