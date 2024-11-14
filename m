From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 00:32:42 +0000
Message-ID: <355785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Porn-Vault](https://gitlab.com/porn-vault/porn-vault) and a NixOS Module for it.

This is my first ever nixpkgs PR, so while I did read the contributing guidelines I might have missed something. Please let me know if I need to change anything!

Some notes:
- ~~I know the startup script is kinda cursed, but it's the cleanest way I was able to make it work with Nix. Please note that:~~
  - ~~It reliably works and does not break other packages (and I've seen stuff way more cursed than this on nixpkgs lol)~~
  - ~~If it was simple to patch PV into working without this, I'd make a PR upstream. Tho I have no node or javascript knowledge.~~
  - ~~I talked to the PV dev on Discord and the next version of PV is planned to remove the need for `izzy` as well as probably allow setting a different tmp folder (instead of creating one on workdir, which is the reason the startup script is needed). When that arrives the startup script will be able to be removed, so honestly I think we can just leave this like this for now and once that version is released I'll make a new PR updating PV and removing the script if that's ok for y'all.~~

Also not a problem anymore. Thanks, Scrumplex!! \^-^

~~- I would love to compile Izzy from source instead of pulling a binary, but I can't get the rustPlatform thing to read the Cargo.toml I provide. It even entirely ignores me if I try to override `buildPhase`! If anyone can make this work, please let me know!!~~
  ~~- As I mentioned, `izzy` is to be deprecated and substituted by something inside PV itself on the next Porn-Vault version (no etas for that tho I think), so if compiling is too much work it might be worth it to just leave it pulling the binary for now until the next PV version is released.~~ I was able to compile izzy from source now

Thanks!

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/355785
base-commit: 1cbb18a94ad1c9066343b098edcbfd165f5fad1d
