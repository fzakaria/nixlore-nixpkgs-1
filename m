From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] radicle: reinit at 1.0.0-rc.8
Date: Sat, 04 May 2024 14:57:45 +0000
Message-ID: <309050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309050
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `radicle-{cli,upstream}` and add `radicle-node`.

## Description of changes

### Rationale for Removal of `radicle-cli`

The repository [`github:radicle-dev/radicle-cli`](https://github.com/radicle-dev/radicle-cli) that `radicle-cli` builds from, was [last tagged on 2022-08-11](https://github.com/radicle-dev/radicle-cli/releases/tag/v0.6.1) and archived on 2023-05-11.

### Rationale for Removal of `radicle-upstream`

The repository [`github:radicle-dev/radicle-upstream`](https://github.com/radicle-dev/radicle-upstream) that `radicle-upstream` builds from, was [last tagged on 2022-07-29](https://github.com/radicle-dev/radicle-upstream/releases/tag/v0.3.2) and archived on 2022-08-01. The release notes say that it shows "a deprecation notification upon startup". There's a [deprecation/sunsetting notice on community.radworks.org](https://community.radworks.org/t/2962).

### Notes on `radicle-node`

#### Source Repository

Development moved from [`github:radicle-dev/radicle-cli`](https://github.com/radicle-dev/radicle-cli) to [`github:radicle-dev/Heartwood`](https://github.com/radicle-dev/heartwood/). However, this repository was archived as the Radicle intensified dogfooding and is now on Radicle itself under [`rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5`](rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5) ([view it via app.radicle.xyz](https://app.radicle.xyz/nodes/ash.radicle.garden/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5)). This is the reason why I decided not to use GitHub but a Radicle node (that is prominent in the community) to fetch sources. It acts as a bridge from the Radicle network to Git over HTTPS. The ref looks a bit weird for technical reasons to do with Radicle itself using Git namespaces.

#### Maintainers

@amesgen, I decided to keep you as maintainer, since you're still contributing to (other parts of) Nixpkgs. Just notify me in case you don't agree.

#### Tests

...are not entirely broken, just flaky. Many unit tests will still execute, and there's a version test. I am working on a NixOS module for Radicle as well, so if I find the time, I might write a NixOS integration test instead of E2E testing via Cargo.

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/309050
base-commit: 49e47cde90f6ad1df8527a2c2eda9f5c3c8fae56
