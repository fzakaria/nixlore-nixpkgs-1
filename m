From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages_5.rocblas
Date: Sun, 16 Jun 2024 07:48:52 +0000
Message-ID: <302412.c2171149732@nixpkgs.nixlore.dev>
In-Reply-To: <302412@nixpkgs.nixlore.dev>
References: <302412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302412#issuecomment-2171149732
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck after upgrade to 24.05 😢. Without `HSA_OVERRIDE_GFX_VERSION=10.1.0` getting not supported and with it set:
```
rocBLAS error: Cannot read /nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary.dat: Illegal seek for GPU arch : gfx1010
 List of available TensileLibrary Files : 
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx90a.dat"
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx908.dat"
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx906.dat"
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx942.dat"
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx1030.dat"
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx1100.dat"
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx1101.dat"
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx1102.dat"
"/nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary_lazy_gfx900.dat"
time=2024-06-16T09:31:08.050+02:00 level=INFO source=server.go:540 msg="waiting for server to become available" status="llm server not responding"
time=2024-06-16T09:31:09.203+02:00 level=ERROR source=sched.go:344 msg="error loading llama server" error="llama runner process has terminated: signal: aborted (core dumped) error:Cannot read /nix/store/y74cnhncj1zbnsg04dmi87rk4q0ybm6n-rocm-path/lib/rocblas/library/TensileLibrary.dat: Illegal seek for GPU arch : gfx1010"
```
*(and it is ROCm 6.0.2 judging by symlinks like `/nix/store/r7mpx3da0rk1l0n6a2nfv2bh8f7b0m0a-hipblas-6.0.2/hipblas` leading out of `rocm-path`)*

And that's despite the fact that currently `rocmPackages.rocblas` have those flags both in `false` by default:

```nix
# https://github.com/ROCm/Tensile/issues/1757
# Allows gfx101* users to use rocBLAS normally.
# Turn the below two values to `true` after the fix has been cherry-picked
# into a release. Just backporting that single fix is not enough because it
# depends on some previous commits.
, tensileSepArch ? false
, tensileLazyLib ? false
```

I also double-checked that those are `false` by adding overlay and observing no re-build:
```nix
  rocmPackages_6 = prev.rocmPackages_6 // {
    rocblas = (prev.rocmPackages_6.rocblas.override {
      # Work-around for https://github.com/ROCm/Tensile/issues/1757
      # https://www.reddit.com/r/ROCm/comments/1bd8vde/psa_rdna1_gfx1010gfx101_gpus_should_start_working/
      # for ROCm 5.2+ till 6.1 released
      tensileLazyLib = false;
      tensileSepArch = false; # https://github.com/ROCm/rocBLAS/issues/1339#issuecomment-1682846493
      # gpuTargets = ["gfx1010"];
    });
  };
```

It looks like as if with ROCm 6 those flags are not effective.

P.S. I think that `rocmPackages.rocblas` not in cache as I had to build it from sources.
P.P.S. And ollama 0.1.38 now require ROCm v6 😢 . So can't just override to use v5.7 without downgrading ollama.
