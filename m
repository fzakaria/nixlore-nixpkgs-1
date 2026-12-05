From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 595.44.16 -> 621.73.04
Date: Sat, 05 Dec 2026 15:11:16 +0000
Message-ID: <597965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597965
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205151116.udi5veA2BuKZoESq0QX5_u6s1iSf_ZnZZq6B9rI3iY4@z>

- December 11th, 2026 - Windows 621.61, Linux 621.73.04
  - Fixes:
    - Fix bugs and crashes with VK_KHR_pipeline_binary and ray tracing pipelines
    - Fix a device loss when graphics pipeline libraries recreated from pipeline binaries are link-time optimized with a different pipeline layout
    - Fix a crash when linking pipeline libraries that use independent-set layouts without an explicit pipeline layout
    - Fix task and mesh shaders reading the wrong descriptor sets with VK_PIPELINE_LAYOUT_CREATE_INDEPENDENT_SETS_BIT_EXT layouts
    - Allow VK_IMAGE_CREATE_ALIAS_SINGLE_LAYER_DESCRIPTOR_BIT_KHR with linear tiling
    - Vulkan Video decode fixes for VP9, H.265 and AV1, including an MMU fault in VP9 decode of streams that change resolution
    - Video queries now report VK_QUERY_RESULT_STATUS_NOT_READY_KHR for results that are not yet available
    - Fix some differences in device feature enables causing unnecessary shader cache misses
    - Improve the performance of shaders that use descriptor heaps
    - Vulkan Video encode surfaces are compressed by default only on Blackwell and newer GPUs
- December 4th, 2026 - Windows 621.51, Linux 621.73.03
  - New:
    - [VK_KHR_maintenance12](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_maintenance12.html)
    - [VK_EXT_cooperative_vector](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_cooperative_vector.html)
    - [VK_EXT_shader_early_and_late_fragment_tests](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_shader_early_and_late_fragment_tests.html)
    - [VK_EXT_vertex_address_binding_unrestricted](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_vertex_address_binding_unrestricted.html)
    - [VK_NV_internal_handle](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_NV_internal_handle.html)
  - Fixes:
    - Additional fixes for Vulkan CTS 1.4.7.1
    - Fix GPU hangs and synchronization issues with barriers, events and back-to-back compute dispatches
    - Fix vkCmdCopyQueryPoolResults returning stale results when VK_QUERY_RESULT_WAIT_BIT is not used
    - Improve the stability of descriptor heaps
    - Fix graphics pipeline library linking and pipeline binary keys
    - Ray tracing fixes for pipeline libraries, acceleration structure builds and scratch buffer alignment
    - Improve cooperative matrix performance and correctness
    - SPIR-V compiler fixes for memory copies, variable pointers, subgroup broadcasts and shader execution reordering
    - Vulkan Video fixes for H.264, H.265 and AV1 decode and encode
    - Fix swapchain and present issues

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597965
base-commit: d40feafe3caf478899a692b2f6f241158c2e2658
