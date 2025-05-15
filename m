From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pixiefairy: init at 0.2.5
Date: Thu, 15 May 2025 19:48:21 +0000
Message-ID: <407446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407446
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my fork of the [pixiefairy](https://github.com/mbovo/pixiefairy) Python application, which I need for `pixiecore` API mode, so I packaged it with Nix. I hope that my changes are merged to the original repository, but I'm also ready to maintain this tool myself. I have created and tested a NixOS module for this package, and plan to get it merged after this.

As far as I know, the original project had only few users, but a similar project [waitron](https://github.com/ns1/waitron) has over 100 stars. Therefore it might be that this project is too small to nixpkgs. However, being small is one of its strengths as it integrates with the pixiecore API enabling its full functionality: to PXE boot different systems based on MAC address.

Resources:
- [NixOS discourse thread](https://discourse.nixos.org/t/packaging-pixiefairy/64307).
- [PR to original author's repository](https://github.com/mbovo/pixiefairy/pull/77)

I hope that `pixiecore` maintainers (@bbigras and @Mic92) could comment whether they think `pixiefairy` is a good addition to the NixOS ecosystem. I think they integrate really well and make PXE booting different systems with NixOS a breeze.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/407446
base-commit: 6d7ec06d6868ac6d94c371458fc2391ded9ff13d
