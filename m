From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.taichi: init at 1.7.3
Date: Sat, 04 Jan 2025 02:12:05 +0000
Message-ID: <370780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370780
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes: #143181

Continuation of #367617, but instead of building from PyPI, this one builds from source!
- [x] OpenGL support works
- [ ] Vulkan support is missing something, compared to #367617.
- [ ] CUDA support is broken with `[llvm_context.cpp:operator()@80] LLVM Fatal Error: Undefined external symbol "__stack_chk_fail"`.
- [ ] ROCm is still in beta, and while `rocmPackages` are not updated to `6.3.x`, I won't be testing it.

TODO:
- [x] The hash needs to be refetched from time to time. Maybe due to the submodules or that the `.git` directory is still present.
      **Solution**: faking a `.git` folder.

Submodules found under `external`:
- [ ] ~~DirectX-Headers~~ Not needed, now windows support
- [ ] FP16: doesn't seem hard to package [repo](https://github.com/Maratyszcza/FP16/tree/master)
- [ ] PicoSHA2: doesn't seem hard to package [repo](https://github.com/okdshin/PicoSHA2/tree/master)
- [x] [SPIRV-Cross](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sp/spirv-cross/package.nix)
- [x] [SPIRV-Headers](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sp/spirv-headers/package.nix)
- [ ] SPIRV-Reflect: could be added too! [repo](https://github.com/KhronosGroup/SPIRV-Reflect)
- [x] [SPIRV-Tools](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sp/spirv-tools/package.nix)
- [x] [Vulkan-Headers](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/vulkan-headers/default.nix)
- [x] [VulkanMemoryAllocator](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/vu/vulkan-memory-allocator/package.nix)
- [ ] assets: maybe not needed? but can be fetched, not a huge burden
- [x] [backward_cpp](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ba/backward-cpp/package.nix)
- [x] [eigen](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/eigen/default.nix)
- [ ] [glad](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/glad/default.nix): it is packaged, but taichi uses [their own version](https://github.com/taichi-dev/taichi_glad_ready/tree/master)
- [ ] [glfw](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gl/glfw3/package.nix): taichi uses [their own version](https://github.com/taichi-dev/glfw/tree/cf9263d56662ee7fcc18add84d91243167cc0328)
- [x] [glm](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gl/glm/package.nix)
- [x] [googletest](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gt/gtest/package.nix)
- [x] [imgui](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/imgui/default.nix)
- [x] [spdlog](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sp/spdlog/package.nix)
- [x] [volk](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/vu/vulkan-volk/package.nix)
`amdgpu_libdevice`, `cuda_libdevice`, and `include` are local folders.

Some of the submodules are frozen to certain commits, so if we would move to building using the version from nixpkgs instead of those, one needs to check first if everything still works!
*Con*: does it still compile/work with newer versions? 📉
*Pro*: easier dependency maintenance 📈 👀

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
GitHub: https://github.com/NixOS/nixpkgs/pull/370780
base-commit: 1ce00b16473356ac51cbc242b480c6908bb0f405
