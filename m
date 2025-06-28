From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] matrix-tuwunel: init at 1.2.0
Date: Sat, 28 Jun 2025 10:58:55 +0000
Message-ID: <420740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420740
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `tuwunel`, a matrix server and ["the official successor to `conduwuit`"](https://girlboss.ceo/~strawberry/conduwuit.txt) (which was in turn a fork of `conduit`).  The package itself is called `matrix-tuwunel` to keep with the nixpkgs naming convention.

https://github.com/matrix-construct/tuwunel/

The derivation is a copy of the `continuwuity` one (another fork of `conduwuit`), except `tuwunel` also uses a fork of `rocksdb` which some extra functions and other changes.  This `rocksdb` fork is kind of annoying because it's just a set of commits in a github repo—there's no "release" of it so to speak—so, we have to reference a repo and a particular revision.

We also add the `matrix-tuwunel` service.  Again, it's mostly a copy of the `matrix-continuwuity` one, with the following differences:
  - All references to continuwuity have been changed to tuwunel,
  - The `allow_announcements_check` setting was removed because it doesn't exist in tuwunel,
  - Replace `services.matrix-tuwunel.settings.global.database_path` with `services.matrix-tuwunel.stateDirectory`.  The latter controls the name of the `/var/lib/<StateDirectory>` directory and it automatically sets the former.  This allows one to switch from the `matrix-conduit` or `matrix-continuwuity` services without having to copy and chown directories.

This PR also adds some basic nixos tests (mostly copied from `continuwuity` again).

I have also cherry-picked this commit into my own 25.05 tree, deployed it, and it seems to work fine (as a replacement for the `tuwunel` flake and as an upgrade to `conduwuit-0.4.6`).

Closes #415469

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420740
base-commit: f2d7b6c4b5581c3b703baae4938884557ca0b497
