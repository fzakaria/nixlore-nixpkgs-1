From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Wed, 19 Feb 2025 14:05:45 +0000
Message-ID: <383387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream overhauled their build system. For nixpkgs, this means cmake instead of make to compile the ggml libs.

This update should mean major performance improvements to those running with CPU-only, as upstream now supports CPU generation specific optimized ggml libs.

I have built this with and without cuda and both are working on my end. I can't test with ROCM.

I also want to note here that setting `gcc.arch` breaks this build. But that is not new. This is because of a nvcc / gcc incompatability bug. Below are some context links I want to combine here just to make it easier for myself to find in the future. When setting `-march`, only a single function call in an init function is holding onto this bug. The rest have been avoided by the llama.cpp team. I can patch that out with an alternative, and the builds do get fixed with, on my system, around a 3% performance gain. However, something else is going on and some model architectures produce completely gibberish output. I can't seem to fix that. Nvidia claims new version of the toolkit add support for the required gcc builtins, but I tried 12.6 and 12.8 and the issue still exists. Ubuntu appears to patch the gcc `amximmintrin.h` file as suggested in the Nvidia forums, as when I check with gcc version `>= 13.2` they still have the old header.
- https://github.com/ggml-org/llama.cpp/pull/10570 https://github.com/ggml-org/llama.cpp/issues/9473
- https://github.com/ggml-org/llama.cpp/pull/9509#issuecomment-2661176283
- https://forums.developer.nvidia.com/t/builtin-ia32-ldtilecfg-and-builtin-ia32-sttilecfg-are-undefined/298516
- https://forums.developer.nvidia.com/t/compilation-errors-with-gcc-versions-11-14-and-cuda-toolkit-12-5-12-6-due-to-undefined-builtin-ia32-ldtilecfg-and-builtin-ia32-sttilecfg-etc/308401
- https://stackoverflow.com/questions/78271025/why-is-nvcc-giving-the-error-identifier-builtin-ia32-ldtilecfg-is-undefined

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/383387
base-commit: f2acf15f1d9fce2b630cc322081bd61f6a59df78
