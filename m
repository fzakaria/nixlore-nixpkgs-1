From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bpftools: Re-apply patch to fix build on powerpc64*
Date: Fri, 04 Jul 2025 11:48:58 +0000
Message-ID: <422391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422391
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch was previously added in https://github.com/NixOS/nixpkgs/pull/198587, and removed in https://github.com/NixOS/nixpkgs/pull/380729 (CC @wolfgangwalther). It still seems necessary for building the debugger.

Previously, it only indicated that it was necessary for powerpc64le, but I've run into this on powerpc64 as well now.
```
  CC      bpf_dbg.o
In file included from /nix/store/zdsdr1j59by3ab1ryvqkx5kpdz30g7k2-glibc-2.40-66-dev/include/asm/sigcontext.h:14,
                 from /nix/store/zdsdr1j59by3ab1ryvqkx5kpdz30g7k2-glibc-2.40-66-dev/include/bits/sigcontext.h:30,
                 from /nix/store/zdsdr1j59by3ab1ryvqkx5kpdz30g7k2-glibc-2.40-66-dev/include/signal.h:301,
                 from /build/linux-6.14.7/tools/bpf/bpf_dbg.c:51:
/nix/store/zdsdr1j59by3ab1ryvqkx5kpdz30g7k2-glibc-2.40-66-dev/include/asm/elf.h:162:9: error: unknown type name '__vector128'; did you mean '__vector_quad'?
  162 | typedef __vector128 elf_vrreg_t;
      |         ^~~~~~~~~~~
      |         __vector_quad
make: *** [Makefile:64: bpf_dbg.o] Error 1
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64-linux
  - [x] aarch64-linux (cross)
  - [x] riscv64-linux (cross)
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422391
base-commit: bb73d9a0ceb2d3e2f68b324265936127272845e6
