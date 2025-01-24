From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:02:19 +0000
Message-ID: <365057.rc1927900679@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1923760712@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1923760712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927900679
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -120,8 +120,8 @@ let
>  
>    useGccForLibs = useCcForLibs
>      && libcxx == null
> +    && targetPlatform.rtlib == "libgcc"
>      && !targetPlatform.isDarwin

`!targetPlatform.isDarwin && !(targetPlatform.useLLVM or false)` here is precisely a case where we have duplication because Darwin does in fact use a primarily LLVM toolchain. Darwin’s runtime library is `compiler-rt`. If someone were to construct a custom Darwin platform with `rtlib == "libgcc"`, then we would want `useGccForLibs` to be `true`. This should be dropped (as should the `isiOS` and probably `useAndroidPrebuilt` checks, as those both use LLVM anyway (and I think `isiOS` is a subset of `isDarwin` already?)).

`libcxx == null` should also presumably be `targetPlatform.cxxlib == "libcxx"`.

I suspect that this is conflating `compiler-rt` and `libc++` because it’s conflating `libgcc` and `libstdc++`. I don’t know how much you can mix and match those, though, so perhaps that conflation is fine. (cc @trofi, also for my previous comment about GCC runtime libraries?)
