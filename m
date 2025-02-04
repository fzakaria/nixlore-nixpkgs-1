From: "andrey-khropov" <andrey-khropov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: use llvm 14 for cuda
Date: Tue, 04 Feb 2025 10:39:37 +0000
Message-ID: <333562.c2633516066@nixpkgs.nixlore.dev>
In-Reply-To: <333562@nixpkgs.nixlore.dev>
References: <333562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333562#issuecomment-2633516066
X-GitHub-Login: andrey-khropov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is [catboost/catboost#2540](https://github.com/catboost/catboost/issues/2540) still a problem? I tried bumping CUDA to 12 but ran into errors like this:
> 
> ```
> catboost>   /nix/store/ccm40rk4zlaarhqncxrfmav3yxkrf89h-glibc-2.40-36-dev/include/bits/string_fortified.h(107):
> catboost>   error: linkage specification is incompatible with previous "stpncpy"
> catboost>   (declared at line 499 of
> catboost>   /nix/store/ccm40rk4zlaarhqncxrfmav3yxkrf89h-glibc-2.40-36-dev/include/string.h)
> catboost>
> catboost>
> catboost>      stpncpy (char * const __attribute__ ((__pass_object_size__ (2 > 1))) __dest, const char *__src, size_t __n) noexcept (true)
> catboost>      ^
> ```

This does not look like an error caused by unsupported CUDA architecture related to https://github.com/catboost/catboost/issues/2540. This is something else.

In conda catboost is built successfully with CUDA 12.0 (and CUDA 12.1 and 12.2 should work as well) using patching CMakeLists by removing unsupported architectures like this:

https://github.com/conda-forge/catboost-feedstock/blob/234a16cbeeeb12bb02bb3eff7282a1cbce9c979f/recipe/build.sh#L57

Static vs shared CUDA libraries could also be an issue (but it does not depend on CUDA version): https://github.com/conda-forge/catboost-feedstock/blob/234a16cbeeeb12bb02bb3eff7282a1cbce9c979f/recipe/build.sh#L64-L66
