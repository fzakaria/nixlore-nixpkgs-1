From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mathematica: allow user to provide version info
Date: Fri, 24 Jan 2025 16:28:47 +0000
Message-ID: <376435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376435
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Say I want to build Wolfram 14.2.0 (AKA Mathematica 14.2.0).  Since the installer is proprietary, it has to be added to Nix Store manually by the user, and then the nix expression for the package will find it using `requireFile`. But for that it needs hash. Most of those are added to `versions.nix`, but #376395 hasn't been merged yet, so I cannot just override `version` and call it a day, I will also need to provide the hash somehow. Okay, let's override `source`! I do it, but the thing still fails, because it still tries to find a matching entry in `versions.nix` and get `version`, `lang`, and some other stuff from there. Even though I have provided everything manually. That's dumb.

I *can* hack around this, and tell it to use `version = "14.1.0"`, while providing source for 14.2.0 instead, but then the version string in the path will be wrong and the benefits of using Nix over just running the installer yourself barely outweigh the pain at that point.

So this PR adds a new optional argument to the expression: `versionInfo`. It is structured the same way as all the entries in `versions.nix`, and if the user provides it, we use that. If not, then we fallback to finding a known entry using the provided `version`, `lang`, & `webdoc`, just like before. So this is fully backwards-compatible.

In both cases, the source will default to `requireFile`, but the user can still override it with `source`.

As a bonus: this does not seem to conflict with #347648 (fundamentally; there might be some trivially resolvable git conflicts though).

To summarize:
- Before this pr:
    1. Find a fitting entry in `versions.nix` based on `version`, `lang`, and `webdoc`.
    2. Build the package using either the provided `source`, if any, or `requireFile` for the installer based on the found entry.
- After this pr:
   1. Use the provided `verionInfo`, if any.
   2. If none, find it from `versions.nix` based on `version`, `lang`, and `webdoc`.
   3. Build the package using either the provided `source`, if any, or `requireFile` for the installer based on the provided or found `versionInfo`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/376435
base-commit: 60dbab5d04ffce502b6cfb21a89c2d2fb2c3deb3
