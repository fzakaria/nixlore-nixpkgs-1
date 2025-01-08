From: "docbobo" <docbobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Wed, 08 Jan 2025 17:03:38 +0000
Message-ID: <372184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Pronounced "eager," [Igir](https😊/igir.io) is a zero-setup ROM collection manager that sorts, filters, extracts or archives, patches, and reports on collections of any size on any OS._ 

This PR achieves two things that are described in more detail below: upgrading to version `3.0.2`, and enabling platform support for Darwin.

## 2.11.0 -> 3.0.2

Version `2.11.0` of igir already contains some pre-built binaries that require their dependencies to be updated via `autoPatchelfHook`. Version `3.0.0` (and thus `3.0.2`) adds two more binaries that require this treatment: `chdman` and `maxcso`.

## Support for Darwin

Similar to Linux, the Darwin build requires patching of binaries since the bundled ones are compiled against homebrew libraries found under `/opt/homebrew`. However, no hook comparable to `autoPatchelfHook` seems to exist (`fixDarwinDylibNames` does not apply in this scenario) at this point in time, and patching is done "manually" via `install_name_tool` on a case by case basis.

### Tests

Since the whole process of manually patching binaries is somewhat more fragile than using `autoPatchelfHook`, this PR also introduces two test cases that execute `chdman` and `maxcso` to determine if they start correctly. As a nice side-effect, the `maxcso` test case also breaks with the stock `v3.0.1` because the `maxcso` binary is missing there (at least on aarch64-linux).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/372184
base-commit: c39d5add0be58b07b701d0d38d43927d82faf711
