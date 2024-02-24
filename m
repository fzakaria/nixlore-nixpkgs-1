From: "LucienLeMagicien" <LucienLeMagicien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brlaser: 6 -> 6-unstable-2023-02-30
Date: Sat, 24 Feb 2024 15:29:07 +0000
Message-ID: <291174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291174
X-GitHub-Login: LucienLeMagicien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I don't know much about packaging or what is the policy on picking from a specific commit, so I'd appreciate any guidance if need be.

## Description of changes

`brlaser` v6 was released on Github in 2019. [In 2020](https://github.com/pdewacht/brlaser/issues/52#issuecomment-623892317) a bug preventing some models of Brother printers from printing images or pdfs with images was been fixed. There has been no Github release since then.

The [Debian package](https://salsa.debian.org/printing-team/brlaser) cherry-picks from master and releases as `v6.3`. Here's the changelog there (https://salsa.debian.org/printing-team/brlaser/-/commit/a47e60ae026c4e81c1fb8dd7f7c998715fc739a1):
>   * fix printing of documents with images (Closes: #999584, #1004133)
>    cherry picked from upstream 9d7ddda8383bfc4d205b5e1b49de2b8bcd9137f1

I tested that this builds correctly (with an overlay version override) and fixes my printing issue (Brother HL-L2300D).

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/291174
base-commit: c99dd2f308d1c1ff59189d935e9ad55a3f144833
