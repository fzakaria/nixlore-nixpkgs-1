From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] bun: fix darwin build and runtime issues
Date: Fri, 22 Nov 2024 16:54:41 +0000
Message-ID: <358195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358195
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

#### Fix runtime crash on macOS 12

Commit: https://github.com/NixOS/nixpkgs/commit/25bd3f09719570e02c33f834a4e71f7a102b9d01
Upstream issue: https://github.com/oven-sh/bun/issues/6035

Wraps the pre-built binary to add `darwin.ICU` to the library path.
This fixes the missing symbol crashes seen on macOS 12:
```
 > Running phase: postPatchelf
       > dyld[69576]: Symbol not found: _ubrk_clone
       >   Referenced from: /nix/store/zz94xy01809rlwp70hakg5ws10acma3v-bun-1.1.36/bin/bun
       >   Expected in: /usr/lib/libicucore.A.dylib
       > /nix/store/nwvga652738sh96zj456ry0xfnh9sjzv-stdenv-darwin/setup: line 1725: 69576 Abort trap: 6           SHELL="bash" $out/bin/bun completions $completions_dir
       For full logs, run 'nix log /nix/store/zhlf2ps8dp2khlk6xpyzhc0mnfif9m15-bun-1.1.36.drv'.
```
`install_name_tool --change` also works, but isn't available with `stdenvNoCC`.

Tested on 12.0.1 and 15.1.

#### Fix hanging build on x86_64-darwin

Commit: https://github.com/NixOS/nixpkgs/commit/07a431c62f30da45b92df914489dd9497c05402e

Skips generating shell completions on x86_64-darwin, which currently causes the "build" to hang in hydra.
Bun requires AVX support to run, which is not available in the version of Rosetta on our builders.
Even if the builders were on macOS 15, which comes with a version of Rosetta _with_ AVX-support, cursory testing suggests that common AVX detection methods do not work under Rosetta.
The [baseline builds of bun now also require AVX support](https://github.com/oven-sh/bun/issues/15139#issuecomment-2482010120) and can't be used to generate completions.

After some discussion with @emilazy, the most reasonable solution we have for now is to disable completions on x86_64-darwin.

- Built on platform(s)
  - [x] x86_64-linux (builds and runs via rosetta in a vm 😂)
  - [x] aarch64-linux
  - [x] x86_64-darwin (build only, via rosetta)
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/358195
base-commit: 9461bfbeea1b4e3233d07f2e3de10465063fef01
