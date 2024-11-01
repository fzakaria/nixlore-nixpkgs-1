From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] bencodetools,uade: Fix build, update, modernise
Date: Fri, 01 Nov 2024 13:10:02 +0000
Message-ID: <352867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352867
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses the `bencodetools` build failure on Hydra, which started after Python got bumped to 3.11 (https://hydra.nixos.org/build/275774889) + general maintenance & update stuff.

- `bencodetools`
  - Drop the python module building from the main package, which gets rid of the error
  - `nixfmt` it
  - Update `src.hash` format, get rid of `meta`-wide `with lib`
  - Update to latest stable version, add `passthru.updateScript`
  - Migrate it to `pkgs/by-name`
  - Re-init the python module as a separate `python3Packages` entry, inheriting lots of details from the main `bencodetools` package but only building the python module
- `libzakalwe`
  - init (needed for newer `uade`)
- `uade`
  - Drop the python tools building. It was already disabled on Darwin due to them not working there, but now that python doesn't like `python setup.py install` anymore, it just doesn't install anymore.
  - `nixfmt` it
  - Modernise
    - `rec` -> `finalAttrs`
    - `--replace` -> `--replace-fail`
    - Use `lib.strings.withFeature`
    - Get rid of `meta`-wide `with lib`
  - Update to latest stable version, add `passthru.updateScript`
  - Migrate it to `pkgs/by-name`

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352867
base-commit: db23837a189284f6514527cc59ca89bb35d21aa7
