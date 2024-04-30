From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] nixops_unstable*: Fix some unstableGitUpdater users
Date: Tue, 30 Apr 2024 17:00:26 +0000
Message-ID: <308048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308048
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

#280501 now makes `unstableGitUpdater` produce versions that match our desired unstable version schema. Start fixing the versions of packages that use it, and their `unstableGitUpdater` arguments as needed.

Tackling nixops & its plugins here. Checked running the update script of all the plugins, which results in the same version & revs as corrected here, and nixops itself (`nixops_unstable_minimal.internals.rawPackage` AFAICT), which would result in a bump (1.7-unstable-2024-02-28 -> 1.7-unstable-2024-04-10).

Review results look not great, but seems [consistent with what Hydra's already reporting](https://hydra.nixos.org/eval/1805996?filter=nixops&compare=1805988&full=#tabs-still-fail):

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- nixops_unstablePlugins.nixops-gce
- nixops_unstablePlugins.nixops-gce.dist
- nixops_unstablePlugins.nixops-hetzner
- nixops_unstablePlugins.nixops-hetzner.dist
- nixops_unstablePlugins.nixops-hetznercloud
- nixops_unstablePlugins.nixops-hetznercloud.dist
- nixops_unstablePlugins.nixops-libvirtd
- nixops_unstablePlugins.nixops-libvirtd.dist
- nixops_unstable_full
- nixops_unstable_full.dist

  14 packages built:

- nixops_unstablePlugins.nixops-aws
- nixops_unstablePlugins.nixops-aws.dist
- nixops_unstablePlugins.nixops-digitalocean
- nixops_unstablePlugins.nixops-digitalocean.dist
- nixops_unstablePlugins.nixops-encrypted-links
- nixops_unstablePlugins.nixops-encrypted-links.dist
- nixops_unstablePlugins.nixops-hercules-ci
- nixops_unstablePlugins.nixops-hercules-ci.dist
- nixops_unstablePlugins.nixops-vbox
- nixops_unstablePlugins.nixops-vbox.dist
- nixops_unstablePlugins.nixos-modules-contrib
- nixops_unstablePlugins.nixos-modules-contrib.dist
- nixops_unstable_minimal
- nixops_unstable_minimal.dist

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
GitHub: https://github.com/NixOS/nixpkgs/pull/308048
base-commit: c82cda9c0600a2785cda8e60962bcc9cc86862db
