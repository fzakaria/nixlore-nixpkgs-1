From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312Packages.taichi: init at 1.7.2
Date: Mon, 23 Dec 2024 11:39:57 +0000
Message-ID: <367617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367617
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging [taichi](https://github.com/taichi-dev/taichi) from PyPI with CUDA, Vulkan, and OpenGL support. I used [jaxlib-bin](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/python-modules/jaxlib/bin.nix) as an inspiration on how to package taichi from PyPI, and in the future the default library should point to a build compiled from source.

Problems:
1. When running `ti example` and selecting, for example, `16`, i.e., `fractal3d_ggui`, it crashes with the following response:
```log
Running example fractal3d_ggui ...
[Taichi] Starting on arch=vulkan
RHI Error: (2) vkAcquireNextImageKHR failed
python3.12: /home/dev/taichi/taichi/rhi/vulkan/vulkan_device.cpp:2808: virtual taichi::lang::StreamSemaphore taichi::lang::vulkan::VulkanSurface::acquire_next_image(): Assertion `false && "Error without return code"' failed.
fish: Job 1, 'ti example' terminated by signal SIGABRT (Abort)
```
Continuation of #233365
Closes #143181

TODO:
- [x] Test on Nvidia machine
- [x] Include hashes for 3.11 and x86/arm darwin systems
- [ ] Fix `RHI Error: (2) vkAcquireNextImageKHR failed` if vulkan is set as arch
- [x] ~~Find out how to enable `amdgpu` support using ROCm, i.e., which library needs to be added~~ It seems like the package needs to be built using llvm from ROCm according to [this](https://github.com/taichi-dev/taichi/issues/6434#issuecomment-1760105316) issue -> not meant for this release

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/367617
base-commit: 83dfdf2470b6b0d5ad3cd3781fa6c7c7f0856ec8
