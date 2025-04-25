From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Fri, 25 Apr 2025 16:44:34 +0000
Message-ID: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update the torch ecosystem:
- `torch`: 2.6.0 -> 2.7.0 https://github.com/pytorch/pytorch/releases/tag/v2.7.0
  cc @teh @thoughtpolice @tscholak
  cc @junjihashimoto
- `torchaudio`: 2.6.0 -> 2.7.0 https://github.com/pytorch/audio/releases/tag/v2.7.0
  cc @junjihashimoto
- `torchvision`: 0.21.0 -> 0.22.0 https://github.com/pytorch/vision/releases/tag/v0.22.0
  cc @ericsagnes
  cc @junjihashimoto

I also added myself as a maintainer for these packages.

cc @prusnak @flokli

## Blockers
- [x] Our `unroll-src` script fails on `torch`'s version
 -> This was caused by a misformed path in the `git-unroll` package. Fixed in #404082.

## Build tracker

|                    | x86\_64-linux | aarch64-linux | x86\_64-darwin | aarch64-darwin |
| :----------------- | :------------ | :------------ | :------------- | :------------- |
| torch              | ✅            | ✅            | ✅             | ✅             |
| torch (CUDA)       | ✅            | ✅            | ✖️             | ✖️             |
| torch (ROCm)       | ✅            | ❔            | ✖️             | ✖️             |
| torchaudio         | ✅            | ✅            | ✅             | ✅             |
| torchaudio (CUDA)  | ✅            | ✅            | ✖️             | ✖️             |
| torchaudio (ROCm)  | ✅            | ❔            | ✖️             | ✖️             |
| torchvision        | ✅            | ✅            | ✅             | ✅             |
| torchvision (CUDA) | ✅            | ✅            | ✖️             | ✖️             |
| torchvision (ROCm) | ✅            | ❔            | ✖️             | ✖️             |

- ✅: building
- ❌: failing
- ✝️: marked as broken
- ✖️: not available
- ❔ : to be determined

---

- Built on platform(s)
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/401807
base-commit: f1f8bbff7247bf95c8c5671afc9243c72dec3dfb
