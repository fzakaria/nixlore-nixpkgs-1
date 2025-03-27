From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse + openimagedenoise: fix build with GCC14
Date: Thu, 27 Mar 2025 13:48:27 +0000
Message-ID: <393413.rc2016696009@nixpkgs.nixlore.dev>
In-Reply-To: <393413.rc2016510049@nixpkgs.nixlore.dev>
References: <393413@nixpkgs.nixlore.dev> <393413.rc2016510049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393413#discussion_r2016696009
X-GitHub-Login: prusnak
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

I opened the issue yesterday https://github.com/RenderKit/oidn/issues/256
