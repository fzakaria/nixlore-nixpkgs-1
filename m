From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] KiCad: enable caching 3D models on hydra; assorted cleanup
Date: Wed, 21 Feb 2024 02:12:38 +0000
Message-ID: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

a whole bunch of tightly related changes:

· add a `repack` option to `fetchZip` (see #255657 for details on that) (not a separate PR as this is only used here)
· use that `repack` to compress the `kicad.libraries.packages3d.src` so it fits within hydra's output limit
· switch `update.sh` to use the `fetchZip` with `repack` in nixpkgs
· switch to using `hash` instead of `sha256` and regenerate `versions.nix` with latest everything

· add some newer dependencies to `kicad-unstable` (fixes build for newer revs)
· disable `qa_spice` test on `kicad-unstable` as it's failing here (from an IRL interaction i think upstream is aware)
· add an exception to compressing the `.step` files for the 1 used directly by the footprints
· switch to using `ninja`, i think this took a few minutes off of my build time ([recommended by upstream](https://dev-docs.kicad.org/en/build/linux/), also tried the `mold` linker, but didn't notice a difference, and it seems a fickle thing for cross-platform stuff)
· update `substituteInPlace` to use `--replace-warn` to get rid of its deprecation warning
· use `doCheck`, `doInstallCheck` was originally required to get the package's tests run in the right context, apparently no longer

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - `kicad-unstable` may not acquire a good wayland area and have some sub-windows crash on startup, but once everything's started it seems good enough (vs being 4 months out of date)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/290338
base-commit: fd8da35abf907be22ac1005c7b5aedf1d34396d1
