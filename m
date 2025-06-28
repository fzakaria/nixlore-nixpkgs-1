From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Sat, 28 Jun 2025 17:08:30 +0000
Message-ID: <420797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did this for C in #399014 but not Rust. Add this to cargoSetupHook.

Also add to rustc because the bootstrap doesn't use cargoSetupHook.

To test:
```nix
nix build -f . rustc cargo pkgsCross.riscv64.pay-respects
objdump -j .text -d ...

# Get this from pkgsCross.riscv64.stdenv.cc
riscv64-unknown-linux-gnu-objdump -j .text -d ...
```
(There may be wrapper scripts that you need to get behind)

Patterns to look for to confirm usage of frame pointers
```
# x86_64

000000000040aa00 <_ZL28find_plugindir_spec_functioniPPKc>:
  40aa00:       55                      push   %rbp
  40aa01:       48 89 e5                mov    %rsp,%rbp  # <- Good
```
```
# aarch64

000000000016a3a4 <_ZN3std3sys12thread_local6native4lazy20Storage$LT$T$C$D$GT$10initialize17h53f3010de99a7b15E>:
  16a3a4:       d10143ff        sub     sp, sp, #0x50
  16a3a8:       a9037bfd        stp     x29, x30, [sp, #48] # <- Note x29, x30 and number
  16a3ac:       f90023f3        str     x19, [sp, #64]
  16a3b0:       9100c3fd        add     x29, sp, #0x30      # <- Good, number same as above but hex
```
```
# riscv64

000000000000e5ee <_ZN3std3sys12thread_local6native4lazy20Storage$LT$T$C$D$GT$10initialize17h151587489d666680E>:
    e5ee:       1141                    addi    sp,sp,-16 # <- Note this number
    e5f0:       e406                    sd      ra,8(sp)
    e5f2:       e022                    sd      s0,0(sp)
    e5f4:       0800                    addi    s0,sp,16  # <- Good, number same as above but positive
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [X] aarch64-linux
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420797
base-commit: e0910df589ae8c3ac24f932b9d21f1e037ff1765
