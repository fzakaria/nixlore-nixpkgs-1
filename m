From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: improve the handling of cuda_compat
Date: Tue, 12 Dec 2023 17:37:23 +0000
Message-ID: <273797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273797
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/cuda-maintainers

## Issue description

#267247 is a first toward enabling `cuda_compat` by default on platforms that support it (currently, the Jetson). However, other solutions - potentially better on the longer term - were mentioned there. This issue gathers them as not to be forgotten.

## Current situation

#267247 adds `cuda_compat` to the DT_RUNPATH of members of the CUDA package set with a mechanism very similar to `autoAddOpenGLRunpathHook` (which, as of now, should rather be called `autoAddDriverPath`).

## Limitations

As mentioned in https://github.com/NixOS/nixpkgs/pull/267247#discussion_r1423182729, things can get hairy if we want to actually _not use_ the current `cuda_compat` for whatever reason (this should be rare, but isn't impossible). The story isn't entirely crystal clear on non-NixOS (Ubuntu-based Jetpack) as well.

## Alternatives or improvements

### Impure binding: put it in `run/openl-driver`

On jetpack-nixos, one possible alternative is to make jetpack responsible of making `cuda_compat` available in the driver path. That is, both the decision and the responsibility to put `cuda_compat/lib/libcuda.so` in `/run/opengl-driver` in place of the original driver. It's easier to change dynamically, without impacting Nixpkgs. It also means cuda packages don't have to care about `cuda_compat` and `autoAddCudaCompatRuntimePath` at all (beside making `cuda_compat` available as a package).

This can't be done currently because `cuda_compat` isn't available in a released NixOS at the time of writing (but will probably be backported to 23.11), and jetpack-nixos is still based on 22.11. So, as long as jetpack-nixos isn't based on a NixOS version recent enough to include `cudaPackages.cuda_compat` available, this isn't possible.

### Pure binding: use stubs for missing libs

This is a variant of the approach of #267247, and the what we actually tried first. The idea is just to add `cuda_compat` to the required `buildInputs` of core cuda packages, maybe with a `patchelf --add-needed` (as most of the time `libcuda` is `dlopen`ed) and let `autoPatchElf` do its magic for the rest.

Unfortunately, `libcuda` itself `dlopen`s two other impure library `libnvrm_mem` and `libnvrm_gpu` which are provided by the driver located in `/run/opengl-driver`. They can't found at build time, and Nix complains. Those are provided by .deb-based packages built as part of jetpack-nixos, and aren't available currently in Nixpkgs. One possibility would be to build against _stubs_ of those libraries instead, which them could be included in Nixpkgs with a relatively low cost. Currently, jetpack [has been patched](https://github.com/anduril/jetpack-nixos/pull/160) instead to make those libraries available as part of `/run/opengl-driver`, but a direct dependency to the actual store location is probably better. This is blocked on knowing if those stubs exist, and getting them from Nvidia.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273797
