From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] treewide: make some unmaintained python packages use the pypa builder
Date: Tue, 07 May 2024 00:45:43 +0000
Message-ID: <309680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309680
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- some criteria I gave myself for which python packages to go through
  - package has no maintainers
  - packages has a name starting with the letter `a`
  - package is still using `format = ...`
  - `rg 'format = "' -l | xargs rg 'maintainers\s*=*.+\[\s*\]' -l | xargs rg 'pname\s*=\s*"a'`
- changes done to each package:
  - use `pyproject = true`
  - move python packages in `nativeBuildInputs` to `build-system`
  - move python packages in `propagatedBuildInputs` to `dependencies`
  - rename `passthru.optional-dependencies` to `optional-dependencies`
  - when previously using `format = "setuptools"`, add `setuptools` to `build-system`
  - use `--replace-fail` instead of `--replace` when needed
  - remove mentions of `pname`, substitute it with string literal
  - change `sha256` to `hash`
  - when needed also do some refactoring to make tests for or fix a previously uncaught issue
- packages not done because of large rebuilds
  - `asgiref` (django, flask, etc)
  - `anytree` (glib)
  - `ansible`, `ansible-core`
  - `attrs`
  - `automat`
  - `aws-sam-translator` (aiobotocore packages)
  - `aiosqlite`

---
Notes:
- this PR triggers ~500 rebuilds
- I'm not yet sure what the commit messages should really be
- TODO: `ase` tests need reasoning for being disabled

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309680
base-commit: 403d5963cc5ca2de87bc891dd9090c9995dc7a97
