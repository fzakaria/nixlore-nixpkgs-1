From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 15 Feb 2025 17:55:43 +0000
Message-ID: <367695.c2661024768@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2661024768
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova : I've built my system from your branch and it works awesome. The build time and the required amount of RAM are insane, I'm wondering if it's possible to make `gpuTargets` globally configurable in order to save on build time. If my understanding is correct, this might work:

```
    nixpkgs.config.packageOverrides = pkgs: rec {
      rocmPackages_6 = pkgs.rocmPackages_6.gfx11;
    };
```

But I'm not sure.

UPD: tried to rebuild my system with:

```
    nixpkgs.config.rocmSupport = true;
    nixpkgs.config.packageOverrides = pkgs: {
      rocmPackages_6 = pkgs.rocmPackages_6.gfx1100;
    };
```

miopen build failed with:

```
-- Performing Test MIOPEN_HIP_COMPILER_HAS_OPTION_OFFLOAD_UNIFORM_BLOCK - Success
-- Hip compiler flags:  -x hip       -D__HIP_PLATFORM_AMD__=1  -DUSE_PROF_API=1 --hip-link       -fno-offload-uniform-block
CMake Error at /nix/store/2sg06yvj3r2j9n3k3ifay9sab65gg20a-unpack-composable_kernel-gfx1100/lib/cmake/composable_kernel/composable_kernelConfig.cmake:24 (include):
  include could not find requested file:

    /nix/store/2sg06yvj3r2j9n3k3ifay9sab65gg20a-unpack-composable_kernel-gfx1100/lib/cmake/composable_kernel/composable_kerneldevice_mha_operationsTargets.cmake
Call Stack (most recent call first):
  CMakeLists.txt:330 (find_package)
```
