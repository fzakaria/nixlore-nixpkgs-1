From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages_5.rocblas
Date: Mon, 08 Apr 2024 07:34:15 +0000
Message-ID: <302412.c2042056236@nixpkgs.nixlore.dev>
In-Reply-To: <302412@nixpkgs.nixlore.dev>
References: <302412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302412#issuecomment-2042056236
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a work-around:

```nix
  rocmPackages_5 = super.rocmPackages_5 // {
    rocblas = (super.rocmPackages_5.rocblas.override {
      # Work-around for https://github.com/ROCm/Tensile/issues/1757
      # https://www.reddit.com/r/ROCm/comments/1bd8vde/psa_rdna1_gfx1010gfx101_gpus_should_start_working/
      # for ROCm 5.2+ till 6.1 released
      tensileLazyLib = false;
      tensileSepArch = false; # https://github.com/ROCm/rocBLAS/issues/1339#issuecomment-1682846493
      gpuTargets = ["gfx1010"];
    }).overrideDerivation (oldAttrs: {
      # work-around for https://github.com/NixOS/nixpkgs/issues/302412
      postPatch = ''
        ${oldAttrs.postPatch}
        rm -v /build/source/build/Tensile/library/Kernels.so-000-gfx1010.hsaco
      '';
    });
  };
```

But it took ~5h for me to re-build all downstream dependencies because I used this in overlay.

So maybe it also worth to re-consider default values until ROCm 6.1 released as mentioned in https://www.reddit.com/r/ROCm/comments/1bd8vde/psa_rdna1_gfx1010gfx101_gpus_should_start_working/

> Note to distribution maintainers: just porting that single fix is not enough because it depends on a previous bug [fix](https://github.com/ROCm/Tensile/pull/1888 "https://github.com/ROCm/Tensile/pull/1888"). It's recommended for now to continue building rocBLAS with `-DTensile_LAZY_LIBRARY_LOADING=OFF` until a release containing both patches comes out.
 
Or maybe there is a way to split package into build and run-time dependencies.
