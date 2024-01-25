From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Thu, 25 Jan 2024 20:19:44 +0000
Message-ID: <283842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Depends on:

- [x] https://github.com/NixOS/nixpkgs/pull/258300 (VLLM uses newer versions of those libraries) - done in staging
- [x] https://github.com/psf/httpbin/issues/36 (As the needed for new werkzeug version is not released. VLLM doesn't depend directly on this, but httpbin is still in the dependency graph, and needs to be built.) - fix backported to staging
- [x] https://github.com/vllm-project/vllm/pull/2581 (Needed for proper sandbox support) - added patch
- [ ] https://github.com/NixOS/nixpkgs/pull/286720
- [ ] https://github.com/NixOS/nixpkgs/pull/286763

I am not very familiar with python packaging in nixos (Though, anything is better than requirements.txt)

Couple of changes were made to fix build due to conflicting dependencies:
- It now depends on torch instead of torch-bin, because plain torch dependency is propagated somewhere, together with duplicate openai-triton package
- xformers and openai-triton were also broken for me due to usage of different torch

I think the only working way here is to use `nixpkgs.config.torchSupport`/`nixpkgs.config.cudaSupport`, as overriding torch dependency doesn't work very well in this case.

It also builds with CUDA for me, though I haven't properly tested it in runtime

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283842
base-commit: c0789aea31798bf1348f5b09ccfca54aa85ab426
