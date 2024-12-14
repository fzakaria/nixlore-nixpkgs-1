From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox-unwrapped: re-enable elf-hack with LTO/LLD, disable with musl
Date: Sat, 14 Dec 2024 13:22:42 +0000
Message-ID: <365185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365185
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The elfhack was completely revamped and is now implemented with the "relrhack", which is compatible with LLD:
https://glandium.org/blog/?p=4297

Exposes a new option elfhackSupport and sets reasonable default based on testing:

|arch |libc  |lto |elfhack |works|
|---------|------|----|--------|-|
|x86_64   |glibc |0   |0       |1|
|x86_64   |glibc |0   |1       |1|
|x86_64   |glibc |1   |0       |1|
|x86_64   |glibc |1   |1       |1|
|x86_64   |musl  |0   |0       |1|
|x86_64   |musl  |0   |1       |1|
|x86_64   |musl  |1   |0       |1|
|x86_64   |musl  |1   |1       |1|
|aarch64  |glibc |0   |0       |1|
|aarch64  |glibc |0   |1       |1|
|aarch64  |glibc |1   |0       |1|
|aarch64  |glibc |1   |1       |1|
|aarch64  |musl  |0   |0       |1|
|aarch64  |musl  |0   |1       |Segmentation Fault|
|aarch64  |musl  |1   |0       |1|
|aarch64  |musl  |1   |1       |Segmentation Fault|
|riscv64  |glibc |0   |0       |?|
|riscv64  |glibc |0   |1       |Configure error: --enable-elf-hack is not available in this configuration|
|riscv64  |glibc |1   |0       |?|
|riscv64  |glibc |1   |1       |Configure error: --enable-elf-hack is not available in this configuration|

Change-Id: I687d4ee68a8e836e5c51a1fde0d28d019c0c66b9

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/365185
base-commit: 14974d2add025f6422fbe4823a9364e1dc9f0db5
