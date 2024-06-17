From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Mon, 17 Jun 2024 19:17:14 +0000
Message-ID: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

(This sits on top of  #318256 ~(go review that!)~, because it takes advantage of a refactoring done there - the only "interesting" commit in this PR is the last one)

Some background: https://discourse.nixos.org/t/future-design-of-hardening-flags/38826

This experimentally implements the hardening flag `hardbackedgecfi` (**hard**ware-based **back**ward edge **C**ontrol **F**low **I**ntegrity) _in different ways_ on the x86_64 and aarch64 linux platforms. The flag is only enabled on the `pkgsExtraHardening` package set here.

Here's where I need some help - I don't have access to hardware that implements either of these features. So while I can do a large rebuild and ensure it doesn't break anything on older systems (for which the features are effectively a no-op), I'm unable to find out how many packages these flags break when the features are actually _active_.

On x86_64 this enables CET "shadow stack" features implemented in (a seemingly random selection of) new Intel processors and AMD Zen3+. It requires a 6.6+ kernel. Helpfully those VPS providers that _do_ have processors supporting this don't necessarily expose the feature to guests, so I'm probably appealing to people with bare metal here to be able to test this properly.

On aarch64 this uses "pac-ret" - pointer authentication of return addresses on the stack. This uses instructions added in ARM 8.3. Unfortunately most (all?) dev board SoCs don't implement anything further than 8.2, and the most widely used processor for cloud ARM instances, the Ampere Altra series, is also ARM 8.2. I do hear that the latest AWS Gravitons implement ARM 9.0, so that's a possibility (I have no personal AWS account though). So far I've managed to test packages (built on native ARM 8.2 hardware) on qemu's TCG aarch64 implementation - which luckily _does_ implement the pointer authentication instructions. Although it's obviously extremely slow and it took me a weekend to (re-)build a small selection of packages with good test suites on some fairly beefy x86_64 hardware. And there are some spurious test failures caused by running the tests on qemu in the first place which doesn't help..

What am I trying to discover? Whether there's significant overlap in the sets of packages broken by these two features. If there isn't, they probably shouldn't be covered by the same hardening flag and I should rethink this.

## Things done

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/320597
base-commit: e3ea8539314d94db0b551f38bfbbe1b82453fe6c
