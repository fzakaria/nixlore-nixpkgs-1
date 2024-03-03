From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openai-triton: update to v2.2.0 pass compiler and libcuda paths to runtime
Date: Sun, 03 Mar 2024 11:51:23 +0000
Message-ID: <292996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292996
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

On VLLM v0.3.3, using mixtral causes triton to use CC in runtime, thus defining CC variable only for build is not enough.

Cc: @happysalada
```
 (_AsyncLLMEngine pid=43320)   File "/nix/store/lgc1qjfq1m8bygz0mdddfwra7cid3xdk-python3-3.11.8-env/lib/python3.11/site-packages/vllm/model_executor/layers/fused_moe/fused_moe.py", line 196, in invoke_fused_moe_kernel
 (_AsyncLLMEngine pid=43320)     fused_moe_kernel[grid](
 (_AsyncLLMEngine pid=43320)   File "<string>", line 63, in fused_moe_kernel
 (_AsyncLLMEngine pid=43320)   File "/nix/store/lgc1qjfq1m8bygz0mdddfwra7cid3xdk-python3-3.11.8-env/lib/python3.11/site-packages/triton/compiler/compiler.py", line 425, in compile
 (_AsyncLLMEngine pid=43320)     so_path = make_stub(name, signature, constants)
 (_AsyncLLMEngine pid=43320)               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 (_AsyncLLMEngine pid=43320)   File "/nix/store/lgc1qjfq1m8bygz0mdddfwra7cid3xdk-python3-3.11.8-env/lib/python3.11/site-packages/triton/compiler/make_launcher.py", line 39, in make_stub
 (_AsyncLLMEngine pid=43320)     so = _build(name, src_path, tmpdir)
 (_AsyncLLMEngine pid=43320)          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 (_AsyncLLMEngine pid=43320)   File "/nix/store/lgc1qjfq1m8bygz0mdddfwra7cid3xdk-python3-3.11.8-env/lib/python3.11/site-packages/triton/common/build.py", line 80, in _build
 (_AsyncLLMEngine pid=43320)     raise RuntimeError("Failed to find C compiler. Please specify via CC environment variable.")
```
Same thing with libcuda, it also needs to be provided to runtime.

This doesn't seem to affect ROCm, however, I'm not sure about of the execution path here.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/292996
base-commit: 482e352ba1e5c05b2ac432427f6db8b428210065
