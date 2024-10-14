From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Upgrade matrix-sdk-crypto-nodejs and reverse-deps to fix build with new rust version
Date: Mon, 14 Oct 2024 05:48:05 +0000
Message-ID: <348448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348448
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# matrix-sdk-crypto-nodejs
matrix-sdk-crypto-nodejs has moved repositories, so this package hasn't been upgraded since April of 2023.

I un-abstracted it and kept beta-3 for the old bridges, and upgraded beta6 to 0.2.0-beta1

beta6 does not compile without https://github.com/matrix-org/matrix-rust-sdk/pull/2517 which is how this was noticed.

Worth noting here that the missed versions are 0.1.0-beta.7 to 0.1.0-beta.12  with 11 being the last to add a feature before the 0.2.0 bump. Looking at the diff/changelog it's pretty minor, so upgrading the 6'es to 0.2.0 is probably fine.

With matrix-appservice-slack being the only thing left in nixpkgs using beta.3 it'd be nice if someone could test if this too could be unpinned.

## Reverse-deps built:
### Beta 3
* [x] matrix-appservice-slack (afaik no encryption used) (lockfile says 0.1.0-beta.3)

### Beta 3 -> 0.2.0-beta1
* [x] matrix-appservice-discord (afaik no encryption used) (lockfile says 0.1.0-beta.6) <-- (now unpinned)

### Beta 6 -> 0.2.0-beta.1
* [x] matrix-hookshot (lockfile says 0.1.0-beta.11)
* [x] matrix-appservice-irc (afaik no encryption used) (lockfile says 0.1.0-beta.11)

### 0.2.0
* [x] mjolnir (lockfile says 0.2.0-beta.1) <- After upgrade

## Reverse-deps tested:
### Beta 3
* [x] matrix-appservice-slack

### Beta 3 -> 0.2.0-beta1
* [ ] matrix-appservice-discord

### Beta 6 -> 0.2.0-beta.1
* [x] matrix-hookshot (lockfile says 0.1.0-beta.11) <-- Tested without encryption
* [x] matrix-appservice-irc (afaik no encryption used) (lockfile says 0.1.0-beta.11)

### 0.2.0
* [x] mjolnir (lockfile says 0.2.0-beta.1) <- After upgrade tested without encryption

# Mjolnir

I didn't manage to get `@tensorflow/tfjs-node`'s gyp modules to compile, so I included a patch that just removes the module that used it. I will try package this again later, but I might need some help here.

Better to get the rest of the improvements, even if the machine learning nsfw classifier has to be disabled for now.

The module also needs some love, but with the small change to disable native encryption by default, it seems to work fine.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/348448
base-commit: 7e823e977e894a8a6d56eb4630478f11c1d0f34b
