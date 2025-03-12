From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] solana-cli: remove Cargo.lock
Date: Wed, 12 Mar 2025 14:02:45 +0000
Message-ID: <389236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389236
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the `Cargo.lock` and fixes a build failure related to `crossbeam-epoch`'s. `build.rs`.

This `crossbeam-epoch` crate is in fact [a fork](https://github.com/solana-labs/solana/blob/7700cb3128c1f19820de67b81aa45d18f73d2ac0/Cargo.toml#L438), which lives [in this branch](https://github.com/anza-xyz/crossbeam/tree/reduced-collection-frequency-for-cargo-patch) and exists due to [performance reasons](https://github.com/solana-labs/solana/issues/22603).

The build fails because the forked `crossbeam-epoch` crate contains a [symlink for `no_atomic.rs`](https://github.com/anza-xyz/crossbeam/blob/reduced-collection-frequency-for-cargo-patch/crossbeam-epoch/no_atomic.rs) that points outside of the crate into the root of the repository. This characteristic already existed in upstream [crossbeam-epoch@0.9.5](https://github.com/crossbeam-rs/crossbeam/blob/crossbeam-epoch-0.9.5/crossbeam-epoch/no_atomic.rs).

Unfortunately, `crossbeam-epoch` is not patchable, as `buildRustPackage` seems to vendor the dependencies of `solana-cli` during the `buildPhase`, which occurs after the `patchPhase`.

This PR makes use of `cargoPatches` to remove the fork and bump to `crossbeam-epoch@0.9.16`, which [removed the build.rs](https://github.com/crossbeam-rs/crossbeam/pull/1037/files#diff-42c3747d1d67bdfddc587189cfca657788bb26bd644e1ed58edd512ee393083b).
I assume this has no impact on the `solana-cli` package, as all built crates are "just" CLI tools for shortlived tasks, as far as their `--help` flag's output shows.

Pinging @0xnetfox @happysalada @aikooo7 to see if they know more.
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/389236
base-commit: 11dab2057fc67732e3f5dcf8da6e857267934c02
