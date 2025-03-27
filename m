From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse + openimagedenoise: fix build with GCC14
Date: Thu, 27 Mar 2025 12:51:01 +0000
Message-ID: <393413.rc2016510049@nixpkgs.nixlore.dev>
In-Reply-To: <393413.patch.069a66325edb@nixpkgs.nixlore.dev>
References: <393413@nixpkgs.nixlore.dev> <393413.patch.069a66325edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393413#discussion_r2016510049
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openimagedenoise/package.nix b/pkgs/by-name/op/openimagedenoise/package.nix
> @@ -15,19 +15,20 @@
> [...]
>    patches = lib.optional cudaSupport ./cuda.patch;
>  
>    postPatch = ''
> -    substituteInPlace devices/metal/CMakeLists.txt \
> -      --replace-fail "AppleClang" "Clang"
> +    # fix build failure with GCC14
> +    substituteInPlace cmake/oidn_platform.cmake \
> +      --replace-fail "set(CMAKE_CXX_STANDARD 11)" "set(CMAKE_CXX_STANDARD 14)"

Looks like one of the patches that won't be compatible with `overrideAttrs (_: { src = ...; })` and that we'd have to keep updating over time. We should maybe warn [upstream](https://github.com/RenderKit/oidn/commit/21bbc89947c0ac504d5daa91e594a6651bebf5f2#diff-1d4d3fb431cc405ec3a543dab305a6d63c60ac453774e781888ebb2f2b997e00R10-R29) that the meaning of cxx_standard has apparently changed from gcc13 to gcc14? Also I don't think it makes much sense to set `CMAKE_CXX_STANDARD` over `target_compile_features` or `CXX_STANDARD`. I'm not a cmake expert, but I feel like `CMAKE_*` variants are better set on the cli or in toolchain files
