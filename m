From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qc71_slimbook_laptop: init at 0-unstable-2025-02-17
Date: Tue, 07 Jan 2025 16:33:19 +0000
Message-ID: <371848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371848
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package fork of the [qc71_laptop package](https://github.com/NixOS/nixpkgs/blob/6faa3519ed0ac0107729849d6a6a23412c65c72e/pkgs/os-specific/linux/qc71_laptop/default.nix) for Slimbook laptop compatibility, hosted at the [Slimbook-Team repo, 'slimbook' branch](https://github.com/Slimbook-Team/qc71_laptop/tree/slimbook)

The difference between the packaging nix files is minimal.

This package includes the patches developed by the Slimbook manufacturer, which mainly revolve around adding support to their own systems for features such as RGB keyboard lighting control and the behaviour of a performance button that some of their models have. They have developed some applications depending on this module.
Certainly limited in potential users, I hope that it is considered "enough usage" for inclusion into Nixpkgs

## Things done

- Built on platform(s)
  - [x] x86_64-linux (NixOS)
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
My laptop tends to OOM on nixpkgs-review, but I'll try. Compiling 22 kernels will take a good while, though...
- [x] Tested basic functionality of all binary files: **I have compiled and loaded the module successfully in kernel versions 6_6 and 6_12, and `journalctl` shows the new features available in my Slimbook laptop**, NixOS 24.11, rev: cbd8ec4de4469333c82ff40d057350c30e9f7d36
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/371848
base-commit: 6c76fd5f512e3225ecff578ded7cbe74347253cc
