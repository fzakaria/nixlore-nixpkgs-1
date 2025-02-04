From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Tue, 04 Feb 2025 20:37:50 +0000
Message-ID: <379411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assertion added in https://github.com/NixOS/nixpkgs/pull/376988 was ineffective, because `pkgs/top-level` has its own assertions that are checked earlier.

Validating the option definition feels like a good place to use the module system's type-checking, so that is done by this PR.

Added a custom `platformType` that accepts string or attr definitions, but performs some additional checks on the attr definitions to ensure they do not contain unexpected attrs.

~~Currently, it checks a blacklist consisting of `[ "parsed" ]`, but this could be expanded if there are other attrs that should not be defined as platform input args.~~ Currently, only `platform ? parsed` is checked.

`coercedTo` is used to ensure `*Platform` options are always attrs, even when defined as strings. This partially restores previous behaviour that was implemented via an `apply` function calling `lib.systems.elaborate`.

Additionally, this PR restores the ability to do `cfg.hostPlatform == cfg.buildPlatform`.

As an alternative, if we really want these options to be write-only, we could warn/throw whenever the `*Platform` options are read (i.e. throw on `apply`). Internal reading could be done via `lib.modules.mergeDefinitions`, see https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1941629120.

See discussion in https://github.com/NixOS/nixpkgs/pull/376988, in particular https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1941693375

cc @wolfgangwalther @roberth

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [x] `nix-build ./nixos/tests/misc.nix`
  - [x] `nix-build ./lib/tests/release.nix`
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379411
base-commit: 6d1737d590717521cd1c8eb1985e25ed26cd0cc0
