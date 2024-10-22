From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] factorio-experimental: 2.0.8 -> 2.0.9
Date: Tue, 22 Oct 2024 18:42:07 +0000
Message-ID: <350528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350528
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Changes

* Achievement logistic-network-embargo updated with different condition for base game and space age.

### Bugfixes

* Fixed a crash when viewing the production statistics GUI while switching surfaces. ([116084](https://forums.factorio.com/116084))
* Fixed unstable global grid position when re-assigning blueprint. ([111005](https://forums.factorio.com/111005))
* Fixed that individual segmented units parts were in the kill statistics.
* Fixed a crash when opening the technology GUI focused on disabled technology. ([116243](https://forums.factorio.com/116243))
* Fixed migration of rails in blueprints in 1.1 version of blueprint library. ([116106](https://forums.factorio.com/116106))
* Fixed a crash when trying to use unsupported audio depth. ([116218](https://forums.factorio.com/116218))
* Fixed a crash when loading some blueprint library contents with mods changed. ([116014](https://forums.factorio.com/116014))
* Fixed a crash when clicking "upgrades" in the wave defense scenario. ([116320](https://forums.factorio.com/116320))
* Fixed Spidertrons receiving up to 8 times extra damage from explosives. ([116246](https://forums.factorio.com/116246))
* Fixed that unpowered inserters could grab items.
* Fixed that some GUIs could be opened behind the technology GUI. ([116252](https://forums.factorio.com/116252))
* Fixed crash in multiplayer when mining modded tree with less stump variants than alive tree variants.
* Fixed it was not possible to open loader gui for input loader. ([116297](https://forums.factorio.com/116297))
* Fixed crash in mod manager in minimal mode when some text used space-age icon rich text tag.
* Fixed that changing surfaces with ghost equipment would not correctly request robots to deliver the equipment. ([116146](https://forums.factorio.com/116146))
* Fixed build sound of huge ghost entities not being ghostly enough. ([116219](https://forums.factorio.com/116219))
* Fixed a crash when item entity marked to be deconstructed is cancel deconstructed while being over belt. ([116374](https://forums.factorio.com/116374))
* Fixed that the runtime server config GUI did not fit on some screen sizes. ([116398](https://forums.factorio.com/116398))
* Fixed GUI effects volume set to zero not being applied on start if background simulations were turned off. ([116461](https://forums.factorio.com/116461))
* Fixed a crash when setting cursor_ghost of a character not assigned to a player. ([116484](https://forums.factorio.com/116484))
* Fixed a crash when reading opened GUIs of a character not assigned to a player. ([116516](https://forums.factorio.com/116516))
* Fixed PvP Scenario unlocking all the trigger technologies. ([116251](https://forums.factorio.com/116251))
* Fixed a crash when changing the force of cargo landing pads.
* Fixed tools items and ammo items could be refilled during cursor split interaction. ([116420](https://forums.factorio.com/116420))
* Fixed that it was not possible to mark legacy rails for deconstruction using deconstruction planner configured for straight-rail. ([116386](https://forums.factorio.com/116386))
* Fixed that the Fulgora starting island could have no breaks in the cliffs. ([116574](https://forums.factorio.com/116574))
* Fixed that deconstruction planner would treat entities with deconstruction alternative as being normal quality.
* Fixed crash when running out of disk space when saving preview for a save file.
* Fixed that passive provider and active provider logistic points could have sections added through the Lua API. ([116137](https://forums.factorio.com/116137))
* Fixed that space platform schedule changes didn't update last user of the space platform hub. ([116560](https://forums.factorio.com/116560))
* Fixed a crash when enabling snap-to-grid when a blueprint had no contents. ([116321](https://forums.factorio.com/116321))
* Fixed that filter inserter was visible in technology icon for fast inserters.
* Fixed that a buffered rocket would briefly render lights south of the rocket silo. ([116132](https://forums.factorio.com/116132))
* Fixed commas and quality icons not allowed in save file names. ([116236](https://forums.factorio.com/116236))
* Fixed crashes when viewing alerts for entities that then die. ([116481](https://forums.factorio.com/116481))
* Fixed incorrect surface condition of a space platform hub. ([116467](https://forums.factorio.com/116467))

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
GitHub: https://github.com/NixOS/nixpkgs/pull/350528
base-commit: da62a01cf93c85935a44fb63dac3802bded0a954
