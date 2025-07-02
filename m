From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mame: use absolute path to bgfx data directory
Date: Wed, 02 Jul 2025 00:55:14 +0000
Message-ID: <421652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421652
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently if you try to use the `bgfx` renderer, MAME outputs an error:
```
Unable to find the BGFX path bgfx, please install it or fix the bgfx_path setting to use the BGFX renderer.
Initializing video module bgfx failed, falling back to opengl
```
because it's looking for the `bgfx` directory inside the working directory. To fix this, you have to explicitly set `bgfx_path` to `/nix/store/whatever1234hash567890-mame-0.277/opt/mame/bgfx`.

This commit changes the default `bgfx_path` to be an absolute path to the right place, similarly to what's already being done for `artpath`, `ctrlrpath`, etc. However, unlike those options, `bgfx_path` can only take a single directory - so this is technically a breaking change if you actually _wanted_ MAME to use `./bgfx`.

This will be more important if MAME ever [switches back to using BGFX as the default renderer](https://github.com/mamedev/mame/issues/10859).

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
    - **Note**: I can run `mame -video bgfx` and not get the error/warning, and video works. I can also set `-bgfx_screen_chains` to `crt-geom`, `crt-geom-deluxe`, or `lcd-grid`, and they all seem to work. However, I'm new to setting up BGFX in MAME[^hbmame], so it's possible I've missed things.
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

[^hbmame]: I hadn't even heard of BGFX before getting the warning from [my build](https://github.com/Rhys-T/nur-packages/blob/master/pkgs/mame/hbmame.nix) of [HBMAME](https://hbmame.1emulation.com/), which apparently still defaults to `bgfx`.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421652
base-commit: b8355b2925de85384aa9664fa82dce9fd2ccbe8f
