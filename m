From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: init at 3.1.0
Date: Sun, 07 Jul 2024 18:52:58 +0000
Message-ID: <325046.rc1667745742@nixpkgs.nixlore.dev>
In-Reply-To: <325046.rc1667377566@nixpkgs.nixlore.dev>
References: <325046@nixpkgs.nixlore.dev> <325046.rc1667377566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325046#discussion_r1667745742
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

That's because the CMake script *says* that it needs one:
https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator/blob/257138b8f5686ae84491a3df9f90a77d5660c3bd/CMakeLists.txt#L3

If you patch this to say `LANGUAGES NONE` instead, then building with `stdenvNoCC` works fine:
```
Running phase: buildPhase
build flags: -j40 SHELL=/nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash
Running phase: installPhase
install flags: -j40 SHELL=/nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash install
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/gmj0mdqfqf499f9mpg2fbmicqz4zfcdm-vulkan-memory-allocator-3.1.0/include
-- Installing: /nix/store/gmj0mdqfqf499f9mpg2fbmicqz4zfcdm-vulkan-memory-allocator-3.1.0/include/vk_mem_alloc.h
-- Installing: /nix/store/gmj0mdqfqf499f9mpg2fbmicqz4zfcdm-vulkan-memory-allocator-3.1.0/share/cmake/VulkanMemoryAllocator/VulkanMemoryAllocatorConfig.cmake
Running phase: fixupPhase
```
