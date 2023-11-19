From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python311Packages.{pkg-about,libpcap}: remove unneeded tox dependancy; fix builds
Date: Sun, 19 Nov 2023 12:00:33 +0000
Message-ID: <268488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268488
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove tox build dependency from python-modules pkg-about and libpcap (both are from same author)

ox is listed as a build requirement but it is never used. however, it is breaking the build due to a tox dependency, cachetools, failing a version check. Updating cachetools causes over 600 rebuilds.

https://github.com/karpierz/pkg_about/blob/1.0.8/pyproject.toml
https://github.com/karpierz/libpcap/blob/1.11.0b7/pyproject.toml

I'm not clear how tox is able to build given it has unmet constraints listed as dependencies in its pyproject.toml.

https://hydra.nixos.org/build/241104816
ZHF: #265948

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- python310Packages.libpcap
- python310Packages.libpcap.dist
- python310Packages.pkg-about
- python310Packages.pkg-about.dist
- python310Packages.pycyphal
- python310Packages.pycyphal.dist
- python311Packages.libpcap
- python311Packages.libpcap.dist
- python311Packages.pkg-about
- python311Packages.pkg-about.dist
- python311Packages.pycyphal
- python311Packages.pycyphal.dist
- yakut
- yakut.dist

## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268488
base-commit: 498738589e1a3dab567c2d3abcc4b8c984a6f9c4
