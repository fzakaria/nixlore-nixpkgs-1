From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: compile r-torch from source
Date: Mon, 30 Sep 2024 03:45:56 +0000
Message-ID: <344593.c2381947287@nixpkgs.nixlore.dev>
In-Reply-To: <344593@nixpkgs.nixlore.dev>
References: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593#issuecomment-2381947287
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After posting this PR, I continued to test out different approaches to getting it to build. I am documenting what I have tried here, and what failed.

1. Modify the pytorch version to `2.0.1` and adjust the hash
    - Pytorch build breaks because `9.0a` is no longer a recognised CUDA capability.
2. Keep (1) and comment out `9.0a` as a cuda capability.
    - fbgemm build breaks with `std::int64_t` not defined
3. Keep (1,2) and globally replace CUDA version by setting `cudaPackages = cudaPackages_11_8` in `all-packages.nix`
    - fbgemm build breaks with `std::int64_t` not defined. Is this because of mismatches between GCC11 and GCC13?
4. Keep (1,2,3) and globally replace gcc13 with gcc11 by setting `default-gcc-version = 11` in `all-packages.nix`
    - nghttp2 fails to build. Can't just replace GCC everywhere.
5. Drop (3,4), keep (1,2), override CUDA version for pytorch that is only seen by R torch
    - pytorch refuses to build because magma CUDA does not match pytorch CUDA
6. Keep (1,2,5) and add an overridden Magma derivation for the overridden pytorch derivation
    - fbgemm build breaks with `std::int64_t` not defined
7. Keep (1,2,5,6), but override `stdenv` in pytorch with `stdenv = pkgs.gcc11Stdenv`
    - pytorch kept using GCC13
8. Keep (1,2,5,6) but override `stdenv` for the entire python package set with `python312 = pythonInterpreters.python312.override {stdenv = gcc11Stdenv;};`
    - pytorch now used GCC11, but tensorboard failed to build


Searching online, it looks like the fbgemm issue is a pytorch issue in verison 2.0.1.
Patches are discussed at https://github.com/spack/spack/issues/41222

Added the patch, tweaked the patch to suit nixpkgs. Now `kineto` is complaining with a similar error. Trialling a patch for `Kineto` that closely matches the patch for `fbgemm`.

That's where this PR is at for now. Hopefully the `kineto` patch gets it to build.
