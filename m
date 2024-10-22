From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] factorio: 2.0.7 -> 2.0.8
Date: Tue, 22 Oct 2024 00:18:59 +0000
Message-ID: <350377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350377
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this also effectively deletes factorio-space-age-experimental; this is left in top-level/all-packages.nix for now since I don't know if they plan to bring it back. Longer term we should make it resolve to stable if it doesn't exist, probably.

### Bugfixes

* Fixed a crash when changing decider combinator conditions or outputs in latency in some cases.
* Fixed a crash when sending a platform with no thrust to a planet and then removing the stop. ([more](https://forums.factorio.com/116133))
* Fixed a crash when robots try to station in a full roboport because their stack size changed.
* Fixed a crash in path finder when migrating 1.0 save files to 2.0.
* Fixed orbital drop slots not counting towards Item count wait condition.
* Fixed space platforms not respecting peaceful and no enemy modes.
* Fixed a crash when downloading multiple mods fails.
* Fixed a crash when clicking "play" while the map preview was running. ([more](https://forums.factorio.com/116202))
* Fixed a crash when drawing a spider leg with length 0. ([more](https://forums.factorio.com/116034))
* Fixed error in loading 1.1 version of blueprint library would prevent starting new map or loading a save. ([more](https://forums.factorio.com/116217))
* Fixed crashes around the Explore Mods GUI with intermittent network connectivity.
* Fixed a crash when viewing a single-product recipe with no main product in Factoriopedia.
* Fixed a crash when pathfinding with a rotated bounding box. ([more](https://forums.factorio.com/115524))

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/350377
base-commit: f6813b803e661b926f159b057a19092681c23752
