From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] stalwart-mail: 0.12.4 -> 0.13.1, stalwart-mail-webadmin: 0.1.28 -> 0.1.31
Date: Tue, 15 Jul 2025 16:25:04 +0000
Message-ID: <425489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425489
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* stalwart-mail: Upgrade from `0.12.4`, skipping `0.12.5`, to `0.13.0`
   * 0.13.0 [breaking changes](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md#upgrading-from-v012x-and-v011x-to-v013x)
   * [changelog `v0.12.5`](https://github.com/stalwartlabs/stalwart/releases/tag/v0.12.5) (replaces #420056 and #424086)
   * [changelog `v0.13.1`](https://github.com/stalwartlabs/stalwart/releases/tag/v0.13.1) -> patch release due to some release bugs
 * stalwart-mail-webadmin:
    * Upgrade from `0.1.28` > `0.1.31`
    * No breaking changes there
    * [Changelog `v0.1.29`](https://github.com/stalwartlabs/webadmin/releases/tag/v0.1.29)
    * [Changelog `v0.1.30`](https://github.com/stalwartlabs/webadmin/releases/tag/v0.1.30)
    * [Changelog `v01.31`](https://github.com/stalwartlabs/webadmin/releases/tag/v0.1.31)
    * Compatibility to `0.13.0` mostly

## Things done

- Release changes check in
  - [x] https://github.com/NixOS/nixpkgs/blob/82f8090f5547aca09fec694a0af6603ef638b746/nixos/tests/stalwart-mail.nix#L62 likely is now `route` instead of `next-hop`. https://github.com/stalwartlabs/website/commit/55f5e5290cfcba9c642d28eed2980c8f396836bc
  - [x] double check, if `--skip` `outbound` has changed -> it has not
  - [x] add assertion/deprecation warnings for the people that are defining the `queue.*.next-hop` through nix

- Built on platform(s)
  - [ ] x86_64-linux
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425489
base-commit: 1a9d7d15942561e956580f06a2e229bf749f96b8
