From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ollama: 0.1.31 -> 0.1.38
Date: Sat, 18 May 2024 07:18:50 +0000
Message-ID: <312608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312608
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Ollama's rocm build was broken in more recent ollama releases, but this has now been (at least partially) fixed by adding `rocmPath` to the wrapper's `LD_LIBRARY_PATH` to allow runtime detection, adding a patch to disable a check that exits compilation early, and enabling `tensileSepArch` and `tensileLazyLib` for `rocblas`. These fixes were discovered thanks to @volfyd in discussions on pr #309330.

Testing of the new version with `acceleration = "rocm";` enabled is highly appreciated. The following command should be able to build it when run in the root of the nixpkgs repository.
``` sh
nix-build --expr '(import ./. {}).ollama.override { acceleration = "rocm"; }'
```
Tinydolphin is a small model that can download quickly, if you don't already have any models.
``` sh
./result/bin/ollama serve &>./ollama-debug.log &
./result/bin/ollama run tinydolphin && kill %%
```
Kill works differently in fish:
``` fish
./result/bin/ollama serve &>./ollama-debug.log &
./result/bin/ollama run tinydolphin && kill (jobs -lg)
```
~~Due to uncertainty about the completeness of this fix, this won't be merged until after the next stable release, which should be soon (see #303285).~~

### Changelog

- [v0.1.32](https://github.com/ollama/ollama/releases/tag/v0.1.32)
- [v0.1.33](https://github.com/ollama/ollama/releases/tag/v0.1.33)
- [v0.1.34](https://github.com/ollama/ollama/releases/tag/v0.1.34)
- [v0.1.35](https://github.com/ollama/ollama/releases/tag/v0.1.35)
- [v0.1.36](https://github.com/ollama/ollama/releases/tag/v0.1.36)
- [v0.1.37](https://github.com/ollama/ollama/releases/tag/v0.1.37)
- [v0.1.38](https://github.com/ollama/ollama/releases/tag/v0.1.38)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/312608
base-commit: ffa4e833edf231c7ad91be44a7332d151b7e4806
