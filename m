From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 16 Feb 2025 01:03:50 +0000
Message-ID: <367695.c2661173684@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2661173684
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, miopen issue is still present:

```
error: build of '/nix/store/a7sk4mic7vg36nm9v20wx0k6572blfig-miopen-6.3.1.drv' on 'ssh-ng://root@pavel-nix.home.7mind.io' failed: builder for '/nix/store/a7sk4mic7vg36nm9v20wx0k6572blfig-miopen-6.3.1.drv' failed with exit code 1;
       last 25 log lines:
       > -- Hip compiler flags:  -x hip       -D__HIP_PLATFORM_AMD__=1  -DUSE_PROF_API=1 --hip-link       -fno-offload-uniform-block
       > CMake Error at /nix/store/c38lpnawr2gqv9b36kxz3i3kxpd0lhwp-composable_kernel-gfx1100-gfx1101-gfx1102-6.4.0-unstable-20241220/lib/cmake/composable_kernel/composable_kerneldevice_other_operationsTargets.cmake:84 (message):
       >   The imported target "composable_kernel::device_other_operations" references
       >   the file
       >
       >      "/nix/store/c38lpnawr2gqv9b36kxz3i3kxpd0lhwp-composable_kernel-gfx1100-gfx1101-gfx1102-6.4.0-unstable-20241220/lib/libdevice_other_operations.a"
       >
       >   but this file does not exist.  Possible reasons include:
       >
       >   * The file was deleted, renamed, or moved to another location.
       >
       >   * An install or uninstall procedure did not complete successfully.
       >
       >   * The installation package was faulty and contained
       >
       >      "/nix/store/c38lpnawr2gqv9b36kxz3i3kxpd0lhwp-composable_kernel-gfx1100-gfx1101-gfx1102-6.4.0-unstable-20241220/lib/cmake/composable_kernel/composable_kerneldevice_other_operationsTargets.cmake"
       >
       >   but not all the files it references.
       >
       > Call Stack (most recent call first):
       >   /nix/store/c38lpnawr2gqv9b36kxz3i3kxpd0lhwp-composable_kernel-gfx1100-gfx1101-gfx1102-6.4.0-unstable-20241220/lib/cmake/composable_kernel/composable_kernelConfig.cmake:24 (include)
       >   CMakeLists.txt:330 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/a7sk4mic7vg36nm9v20wx0k6572blfig-miopen-6.3.1.drv'.
```
