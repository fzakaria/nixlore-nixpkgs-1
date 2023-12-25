From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv4.cxxdev: deps not propagated when cudaSupport=false
Date: Mon, 25 Dec 2023 11:45:15 +0000
Message-ID: <276691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276691
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In https://github.com/NixOS/nixpkgs/pull/271078 I introduced an ugly hack meant to solve the issue that packages like `opencv4` and `python3Packages.torch` declare some dependencies public, enforcing their (cmake) consumers to know details of the flags with which they had been built. E.g. when one builds opencv with cuda support, the `OpenCVConfig.cmake` contains `find_package(CUDAToolkit REQURIED ...)`. The immediate solution to this issue is `propagatedBuildInputs` (a package using opencv doens't have to know about cuda, because opencv propagates it). CUDA being a heavy dependency we don't want to keep at runtime (e.g. in the python `withPackages` environments), the hack in https://github.com/NixOS/nixpkgs/pull/271078 introduces a new output named `cxxdev` used just for propagating the cmake dependencies. The ugly hack probably won't be required once we have https://github.com/NixOS/nixpkgs/pull/102613 or https://github.com/NixOS/nixpkgs/pull/102613

The ugly hack works fine when the `setupCudaHook` is sourced by the derivation declaring the cxxdev output, because it propagates all the other outputs: https://github.com/NixOS/nixpkgs/blob/f388642433ce2124533ff29d683efdf3737ac632/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh#L108-L117

The ugly hack's currently broken in `opencv4` with `cudaSupport = false` because the real `dev` output isn't propagated in the non-cuda branch.

### Steps to reproduce

- `nix build github:SomeoneSerge/nixpkgs/fix/opensfm-opencv-cuda#python3Packages.opensfm` (broken)
- `nix build -I nixpkgs=flake:github:SomeoneSerge/nixpkgs/fix/opensfm-opencv-cuda -f '<nixpkgs>' --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; allowUnfree = true; }' -L python3Packages.opensfm` (works)

## Technical details
```
❯ nix flake metadata github:SomeoneSerge/nixpkgs/fix/opensfm-opencv-cuda
Resolved URL:  github:SomeoneSerge/nixpkgs/fix/opensfm-opencv-cuda
Locked URL:    github:SomeoneSerge/nixpkgs/56066347c4561a3b261a59658f3b25daab68a063
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/h3b7vp0pwkracc3zp6vzw01h51l8cq4n-source
Revision:      56066347c4561a3b261a59658f3b25daab68a063
Last modified: 2023-12-17 00:45:24
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276691
