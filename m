From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] foundry: init at nightly-deb31169
Date: Sun, 28 Jan 2024 04:41:16 +0000
Message-ID: <284414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284414
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Foundry is a portable, modular toolkit for Ethereum application development written in Rust.

An `update-svm-lists.sh` script is included as a helper for myself / other maintainers to periodically update the solidity binary lists required by the `svm-rs` crate.

### Linux

On my `x86_64-linux` I was able to build foundry and run each of the tools. I tested `forge` by:
1. Creating a new project with `forge init test-proj && cd test-proj`
2. Building the project with `forge build`
```console
$ forge init test-proj && cd test-proj
Initializing /home/mindtree/repo/test-proj...
Installing forge-std in /home/mindtree/repo/test-proj/lib/forge-std (url: Some("https://github.com/foundry-rs/forge-std"), tag: None)
Cloning into '/home/mindtree/repo/test-proj/lib/forge-std'...
remote: Enumerating objects: 2135, done.
remote: Counting objects: 100% (2131/2131), done.
remote: Compressing objects: 100% (696/696), done.
remote: Total 2135 (delta 1419), reused 2049 (delta 1368), pack-reused 4
Receiving objects: 100% (2135/2135), 590.33 KiB | 5.47 MiB/s, done.
Resolving deltas: 100% (1419/1419), done.
Submodule 'lib/ds-test' (https://github.com/dapphub/ds-test) registered for path 'lib/forge-std/lib/ds-test'
Cloning into '/home/mindtree/repo/test-proj/lib/forge-std/lib/ds-test'...
remote: Enumerating objects: 313, done.
remote: Counting objects: 100% (171/171), done.
remote: Compressing objects: 100% (87/87), done.
remote: Total 313 (delta 90), reused 135 (delta 75), pack-reused 142
Receiving objects: 100% (313/313), 71.98 KiB | 3.79 MiB/s, done.
Resolving deltas: 100% (129/129), done.
    Installed forge-std v1.7.6
    Initialized forge project

$ forge build
[⠊] Compiling...
[⠰] Installing Solc version 0.8.23
[⠔] Successfully installed Solc 0.8.23
[⠰] Compiling 24 files with 0.8.23
[⠒] Solc 0.8.23 finished in 2.74s
Compiler run successful!
```
### macOS

For macOS I only have a `aarch64-darwin` machine available. Disabling the `meta.platforms` temporarily, I was able to successfully build `foundry` and run the tools, however as solidity binaries are only available for `x86_64` `forge build` would fail. I've disabled `aarch64-darwin` until the solidity team begin distributing binaries for `aarch64-darwin`. I've added a note about this above the `meta.platforms` attribute.

---

Closes #239614
Closes #211587

cc @thedavidmeister @EvanPiro in case you're interested in testing this! To do so, fetch this branch, `nix-build -A foundry` and find the bins in `result`.

## Description of changes

N/A

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/284414
base-commit: a25818162ffff6c490e3f93ea4a1ebb352128d45
