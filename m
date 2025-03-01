From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 01 Mar 2025 11:25:36 +0000
Message-ID: <367695.c2692156691@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2692156691
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if I build with 

```
 nixpkgs.config.packageOverrides = pkgs: {
      rocmPackages_6 = pkgs.rocmPackages_6.gfx1100;
    };
```

miopen fails in 54aead4fce19384a89efc27aa4c6624d12005798: 


```
-- Hip compiler flags:  -x hip       -D__HIP_PLATFORM_AMD__=1  -DUSE_PROF_API=1 --hip-link       -fno-offload-uniform-block
CMake Error at /nix/store/rnymg6yhwzhb8wdn3ylyc4j57df49kmd-composable_kernel-gfx1100-6.4.0-unstable-20241220/lib/cmake/composable_kernel/composable_kernelConfig.cmake:24 (include):
  include could not find requested file:

    /nix/store/rnymg6yhwzhb8wdn3ylyc4j57df49kmd-composable_kernel-gfx1100-6.4.0-unstable-20241220/lib/cmake/composable_kernel/composable_kerneldevice_mha_operationsTargets.cmake
Call Stack (most recent call first):
  CMakeLists.txt:330 (find_package)
```
