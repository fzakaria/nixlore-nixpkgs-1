From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 04 Sep 2024 01:40:51 +0000
Message-ID: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This does 3 things:

- installs the `com.bitwarden.Bitwarden.policy` polkit action file (required for system authentication)
- patches bitwarden to not try to install it manually into `/usr/share/polkit-1/actions/`
- patches bitwarden to return the path to our wrapper script when it looks for its executable instead of returning the path to electron (see [this comment](https://github.com/Bvngee/nixpkgs/blob/adca5a7480c2e21bb085efa58aa3a9a370588a9c/pkgs/by-name/bi/bitwarden-desktop/package.nix#L49-L52)). This is required for Native Messaging to work (part of system auth)

now we can use bitwarden-desktop to authenticate with biometrics in the web extension via polkit and native messaging :)

Relevant:
- [Archlinux issue](https://gitlab.archlinux.org/archlinux/packaging/packages/bitwarden/-/issues/2), [AUR fix](https://gitlab.archlinux.org/archlinux/packaging/packages/bitwarden/-/commit/bb7b0551349319f1439e08e778bc1819d31af80b)
- [GitHub comment](https://github.com/bitwarden/clients/pull/4586#issuecomment-2308934096) explaining the exe path problem (on the biometrics PR)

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/339384
base-commit: 402a74f19ad0d46bb559e3139bbc1f61f7a5774c
