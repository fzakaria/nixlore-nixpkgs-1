From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildPythonPackage: Reimplement `format = "setuptools"` in terms of `format = "pyproject"`
Date: Thu, 07 Dec 2023 13:09:48 +0000
Message-ID: <272678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272678
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This change reimplements the behaviour of `format = "setuptools"` to use `pypaBuildHook`, allowing us to deprecate `setuptoolsBuildHook`.

To accomplish compatibility with the any unchanged expressions `pyprojectSetuptoolsLegacyHook` was created.

The hook is responsible for three things:
- Remaps `setupPyGlobalFlags` to `pypaBuildFlags`
- Remaps `setupPyBuildFlags` to `pypaBuildFlags`
- Patches `pyproject.toml` to opt out of the build-system declared and to use setuptools's legacy backend instead.
  Tools such as Flit and older versions of Poetry generates setup.py files for backwards compatibility with older pre PEP-517 tooling. Such behaviour causes issues when we're building in PEP-517 mode, because `build` will try to import the defined build backend which was never added as a build input when `format = "setuptools"` was set.
  When `format = "setuptools"` is passed to `buildPythonPackage` it will forcibly use setuptools PEP-517 legacy backend.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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

cc @FRidh @mweinelt @jonringer @tjni
cc @figsoda

See related issues:
- https://github.com/NixOS/nixpkgs/issues/253154

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272678
base-commit: 7fed2c83f731619a619bb0ccdbad080f6d4e62bf
