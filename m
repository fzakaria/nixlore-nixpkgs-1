From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] {buildRustCrate, defaultCrateOverrides}: remove
Date: Tue, 14 Jan 2025 13:50:32 +0000
Message-ID: <373744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373744
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation and historical background

The `buildRustCrate` helper was introduced in 2017 by https://github.com/NixOS/nixpkgs/commit/5a0d954156a26853dc0b5f301e839360289f880a for the purpose of allowing Rust packages created through [carnix](https://github.com/nix-community/carnix) to be included in nixpkgs.
Similar to [crate2nix](https://github.com/nix-community/crate2nix), carnix generated a rather large Nix expression `Cargo.nix` from a cargo lockfile.

As carnix has been unmaintained since 2019, @figsoda removed it in https://github.com/NixOS/nixpkgs/pull/202394.
Ever since, `buildRustCrate` has been left in a state where it was exposed by nixpkgs, but nothing inside nixpkgs depended on it.
The tests for `buildRustCrate` were previously maintained by @andir, but have been left without a maintainer since https://github.com/NixOS/nixpkgs/commit/31e5b8dc2198eacec3e009e21fc8226486aa674e.

It is unlikely that packages using `buildRustCrate` would ever be allowed inside nixpkgs again, partially due to the size of such generated `Cargo.nix` expressions.
In fact, nixpkgs is currently in progress of removing all occurences of `Cargo.lock`, motivated by @Atemu in https://github.com/NixOS/nixpkgs/issues/327063 and enabled by the @TomaSajt with the recently introduced `rustPlatform.fetchCargoVendor` in https://github.com/NixOS/nixpkgs/pull/349360.

## Considerations against removal

It is noteworthy that `buildRustCrate` is not without maintenance, seeing [a few changes and improvements](https://github.com/NixOS/nixpkgs/commits/master/pkgs/build-support/rust/build-rust-crate) per year.
A popular solution for packaging Rust outside nixpkgs that depends on `buildRustCrate` is crate2nix, which allows building and caching every crate in its own derivation.
crate2nix's [own docs](https://github.com/nix-community/crate2nix/blob/master/docs/src/content/docs/50_contributing/05_code.md#hacking-on-buildrustcrate-in-nixpkgs) state:

> Since `crate2nix` heavily depends on `buildRustCrate` in `nixpkgs`, it makes
sense to hack on them together.
>
> To be able to provide pull requests, you probably want to fork
> [nixpkgs](https://github.com/NixOS/nixpkgs) first. Once you have done that,
> clone that fork into some local directory (separate from crate2nix).

In this regard, it may be in crate2nix's own interest to continue maintenance of `buildRustCrate` inside their own repository.

Furthermore, there are ongoing discussions initiated by @emilazy in https://github.com/NixOS/nixpkgs/issues/333702 to package Rust crates separately, possibly encouraging leaving `buildRustCrate` in tree in case it will be needed to implement such a Rust package set.
However, since the introduction of `fetchCargoVendor`, the urgency of such a package set seems to have shrunk.

## Required actions if this were to be merged

While `buildRustCrate` is not needed by nixpkgs anymore, it still is a vital part of the Nix Rust community outside nixpkgs, in particular because of the popularity of crate2nix.
It should either be moved to a shared repository inside https://github.com/nix-community/ or become a part of crate2nix itself.

## Ping for other maintainers involved in `buildRustCrate`

(this list may be non-exhaustive)

- @Kranzes
- @flokli
- @kolloch

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373744
base-commit: efa8c5237d187cbe90e5d154d5595571a5ce23c5
