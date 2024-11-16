From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sat, 16 Nov 2024 15:41:57 +0000
Message-ID: <356497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## New packages:
- python vulkan api bindings: https://github.com/realitix/vulkan, https://pypi.org/project/vulkan/
- upscayl-ncnn, a fork of realesrgan-ncnn-vulkan: https://github.com/upscayl/upscayl-ncnn/tree/master
- upscaler, a gtk/libadwaita image upscaling gui: https://tesk.page/upscaler/, https://gitlab.gnome.org/World/Upscaler

The python vulkan api bindings might or might not work on darwin systems too, I do not have any way to check.
This module can be tested individually against the [example program](https://raw.githubusercontent.com/realitix/vulkan/refs/heads/master/example/example_sdl2.py) using `nix-shell -E 'with import /path/to/local/nixpkgs {}; mkShell { buildInputs = [ (python312.withPackages(ps: with ps; [ vulkan ]))  ]; }' --run python3 /path/to/example/file`

upscayl-ncnn is a fork of realesrgan-ncnn-vulkan which is already packaged for nix. Therefore, the package definition is *very* similar. I assumed the fork will run on darwin systems too, like upstream does. I do not have any way to test however. The patches had to be adapted to apply cleanly on the fork. Upscayl-ncnn is not yet part of nixpkgs because upscayl nixpkg is a repackaged AppImage, thus not building the backend from source.
This can be tested individually by `upscayl-bin -i INPUT.png -o OUTPUT.png`

Upscaler is a regular GUI app with desktop entry and everything. It will depend on the other two packages and thus can't really be tested individually. It should just work. Tested on nixos x86_64-linux.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/356497
base-commit: fe38cf004cea1390f8182000ea280505429de0f4
