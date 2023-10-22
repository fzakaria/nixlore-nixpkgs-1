From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos-rebuild: Locally own the nixos-rebuild (bash) completions
Date: Sun, 22 Oct 2023 06:58:55 +0000
Message-ID: <262684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262684
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I've finally been irritated enough about the `nixos-rebuild` completion being incorrect this week to finally take a look at fixing this.

The [nix-bash-completions](https://github.com/hedning/nix-bash-completions) project is currently pretty inactive. This is why I've made the completions here in this repo.

I also believe that the completions should benefit from proximity with the implementation, which is why it's living with the `nixos-rebuild` implementation.

Note that the implementation is bespoke, as (as bad as it sounds) I didn't want to have any licensing issues in "importing" code into this repo directly.

It also calls into the Nix completion to complete some of the options it could complete. For now, I believe only `--option` has useful completion, but I haven't tested with the flake-centric options.

This is my first time writing a completion, and learning about the intricacies of them, so please advise if I did any faux-pas.

There is *technically* a breaking change in 61d5040ef113029678055d05e3d6b90cd97169ef, but given it was entirely and thoroughly broken, I don't think it needs a set of release notes.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - (N/A) x86_64-darwin
  - (N/A) aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262684
base-commit: 9cbf28e806f152d3d03ab592af030ad72aa45bd8
