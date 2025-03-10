From: "joyfulcat" <joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] waterfox: init at 6.5.6
Date: Mon, 10 Mar 2025 13:07:44 +0000
Message-ID: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces Waterfox, a privacy-focused, multi-platform web browser based on Firefox, at version 6.5.4. This package uses the official prebuilt Linux tarball and includes desktop integration, hardware acceleration support, and a custom preferences file to disable auto-updates (per Nixpkgs conventions). See https://www.waterfox.net/ for more about Waterfox.

This new package addition is necessary to provide Nix users with an alternative privacy-focused browser option which is especially important after the recent Firefox TOS debacle, with community interest resurrecting in #188883 a few days ago. 

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
  - N/A (tested on Linux with sandboxing enabled)
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) - N/A, no specific NixOS tests for this package
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) - N/A, no built-in test suite
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) - N/A
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages - N/A
  - Tested basic functionality: Waterfox launches, browses websites (e.g., YouTube), and supports hardware acceleration. No errors observed in console.
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - New package, no dependents affected.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - `./result/bin/waterfox` works as expected.
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking - N/A
  - [ ] (Module updates) Added a release notes entry if the change is significant - N/A
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module - N/A, new package only, no release note added.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
  - Single package addition, proper commit message (`waterfox: init at 6.5.4`), complete `meta` section, tested with sandboxing.

Maintainers: Added myself (@joyfulcat) in `maintainers/maintainer-list.nix`.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388679
base-commit: c86abe4c392d138033a00e75f00018dafaa1127c
