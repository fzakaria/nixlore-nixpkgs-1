From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] umu-launcher{-unwrapped}: 1.2.5 -> 1.2.6; add update script
Date: Thu, 20 Mar 2025 13:41:27 +0000
Message-ID: <391570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391570
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added `passthru.updateScript`
- Bumped version to 1.2.6
- See [Changelog](https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.6)

The update script can be used by the maintainers/scripts/update.nix script:
```sh
# Attempt to update a specific package:
nix-shell ./maintainers/scripts/update.nix --argstr package umu-launcher-unwrapped

# Or all packaged you maintain:
nix-shell ./maintainers/scripts/update.nix --argstr maintainer MattSturgeon
```
This should bump `version` to the latest released tag, and update the `src` and `cargoDeps` hashes. See [Automatic package updates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) in the `./pkgs` readme.

cc maintainers: @diniamo @LovingMelody

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested, as applicable:
  - [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391570
base-commit: 72cda846bfc8254323007bdd428f19f3d6e85345
