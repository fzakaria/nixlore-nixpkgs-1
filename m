From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] olympus: init at 24.03.11.21
Date: Tue, 12 Mar 2024 08:53:32 +0000
Message-ID: <295258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295258
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Olympus is a cross-platform GUI [Everest](https://everestapi.github.io/) installer and Celeste mod manager.

Something hacky was done in the packaging, and I think I have explained everything in the comments. Besides, #295022, EverestAPI/Olympus#85, and #294661 need to be resolved before I can finish packaging it.

There is a known problem about this package on NixOS: On NixOS, one cannot launch Steam installations of Everest / Celeste from Olympus. The way it launches Celeste is by directly executing steamapps/common/Celeste/Celeste, and it does not work on NixOS (even with steam-run). This should be considered a bug of Steam on NixOS (and is probably very hard to fix).

I am considering packaging the map editors [Ahorn](https://github.com/CelestialCartographers/Ahorn) and [Lönn](https://github.com/CelestialCartographers/Loenn) separately. If I do so, I may have to patch Olympus for it to recognize the nix installations of the map editors (and if I decide to do that, I would actually prefer maintaining a new fork of Olympus because it is just so obsessed with managing the installations on its own). Ideas are welcome, especially from Celeste modding community (FYI, I myself is not a mod creator). Currently, one can let Olympus install and launch Lönn successfully once #295022 is fixed, but letting Olympus installing Ahorn is completely broken right now.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/295258
base-commit: a35c3d443236cf60f41afd2c60ab3b684fc5feb7
