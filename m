From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.pyregion: 2.1.1 -> 2.2.0; fix darwin build
Date: Sun, 26 Nov 2023 04:35:53 +0000
Message-ID: <270042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/astropy/pyregion/blob/2.2.0/CHANGES.rst

add -Wno-error=int-conversion for clang to not error out on cython generated code. (code returns NULL rather than 0). gcc warns but does not error.

- enable all unit tests for darwin
- cleanup the propagatedBuildInputs
- remove stale substitueInPlace

ZHF: #265948
https://hydra.nixos.org/build/241194996

darwin failures due to https://hydra.nixos.org/build/241694951 which will be fixed when this and #270027 are merged

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist

  4 packages built:

- python310Packages.pyregion
- python310Packages.pyregion.dist
- python311Packages.pyregion
- python311Packages.pyregion.dist

<hr>

with this PR and #270027 all packages build

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  28 packages built:

- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.astropy-healpix
- python310Packages.astropy-healpix.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python310Packages.pyregion
- python310Packages.pyregion.dist
- python310Packages.reproject
- python310Packages.reproject.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.astropy-healpix
- python311Packages.astropy-healpix.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.pyregion
- python311Packages.pyregion.dist
- python311Packages.reproject
- python311Packages.reproject.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist

<hr>

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python310Packages.pyregion
- python310Packages.pyregion.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.pyregion
- python311Packages.pyregion.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/270042
base-commit: 46e11ae73d8b8afaa10afe62b143ffb16775b263
