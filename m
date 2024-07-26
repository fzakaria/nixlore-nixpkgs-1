From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yx: support cross-compiling
Date: Fri, 26 Jul 2024 09:40:36 +0000
Message-ID: <330129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330129
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The upstream Makefile needed some tweaks to make it work.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


```console
$ nix-build -A yx
/nix/store/a2rsgs5g9wmadm4fpc4fchfrx0mi075d-yx-1.0.2

$ find /nix/store/a2rsgs5g9wmadm4fpc4fchfrx0mi075d-yx-1.0.2 -type f
/nix/store/a2rsgs5g9wmadm4fpc4fchfrx0mi075d-yx-1.0.2/bin/yx
/nix/store/a2rsgs5g9wmadm4fpc4fchfrx0mi075d-yx-1.0.2/share/man/man1/yx.1.gz

$ nix-build --attr pkgs.yx.passthru.tests
/nix/store/r8b3ml7fn4ixq8hdydlc8xppj6k8axfk-yx-1.0.2-test-version

$ nix-build --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' -A yx
/nix/store/p077j48pvg73xq2f64r57sx8kzibk51x-yx-aarch64-unknown-linux-gnu-1.0.2

$ find /nix/store/p077j48pvg73xq2f64r57sx8kzibk51x-yx-aarch64-unknown-linux-gnu-1.0.2 -type f
/nix/store/p077j48pvg73xq2f64r57sx8kzibk51x-yx-aarch64-unknown-linux-gnu-1.0.2/bin/yx
/nix/store/p077j48pvg73xq2f64r57sx8kzibk51x-yx-aarch64-unknown-linux-gnu-1.0.2/share/man/man1/yx.1.gz

$ file /nix/store/p077j48pvg73xq2f64r57sx8kzibk51x-yx-aarch64-unknown-linux-gnu-1.0.2/bin/yx
/nix/store/p077j48pvg73xq2f64r57sx8kzibk51x-yx-aarch64-unknown-linux-gnu-1.0.2/bin/yx: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/585wgmdaa952yyla33kffm733a8xbh32-glibc-aarch64-unknown-linux-gnu-2.39-52/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped

$ nix-build --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' --attr pkgs.yx.passthru.tests
/nix/store/i3sm9b4cvk5phr82lv7r95zqad1ajh3n-yx-aarch64-unknown-linux-gnu-1.0.2-test-version
```

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330129
base-commit: b34ee7d48436cb46343de9daf5abdc3bcab0dec3
