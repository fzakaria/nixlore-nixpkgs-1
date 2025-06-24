From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fosrl-pangolin: 1.2.0 -> 1.8.0
Date: Tue, 24 Jun 2025 11:28:16 +0000
Message-ID: <419533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419533
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: [1.3.0](https://github.com/fosrl/pangolin/releases/tag/1.3.0), [1.3.1](https://github.com/fosrl/pangolin/releases/tag/1.3.1), [1.3.2](https://github.com/fosrl/pangolin/releases/tag/1.3.2), [1.4.0](https://github.com/fosrl/pangolin/releases/tag/1.4.0), [1.5.0](https://github.com/fosrl/pangolin/releases/tag/1.5.0), [1.5.1](https://github.com/fosrl/pangolin/releases/tag/1.5.1), [1.6.0](https://github.com/fosrl/pangolin/releases/tag/1.6.0), [1.6.1](https://github.com/fosrl/pangolin/releases/tag/1.6.1), [1.6.2](https://github.com/fosrl/pangolin/releases/tag/1.6.2), [1.7.0](https://github.com/fosrl/pangolin/releases/tag/1.7.0), [1.7.1](https://github.com/fosrl/pangolin/releases/tag/1.7.1), [1.7.2](https://github.com/fosrl/pangolin/releases/tag/1.7.2), [1.7.3](https://github.com/fosrl/pangolin/releases/tag/1.7.3), [1.8.0](https://github.com/fosrl/pangolin/releases/tag/1.8.0).

This combined update introduces a new database type for Pangolin: PostgreSQL. The module for it will come at a later date, so no separate package for it right now.

1.6.0 also introduces the `pangctl` command, which has inspired me to write the spaghetti you see in the `preFixup` section of the diff. By wrapping the `*.mjs` files to actual commands in `$out/bin`, we can simplify the NixOS module, make it easier to access `pangctl`, and allow non-NixOS users to start a Pangolin server without much hassle.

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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/419533
base-commit: f776abb2647e2e13d8b0e7b395278f175189fd50
