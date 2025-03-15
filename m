From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 15 Mar 2025 22:04:47 +0000
Message-ID: <367695.rc1997349643@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1981390131@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1981390131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1997349643
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocsolver/default.nix b/pkgs/development/rocm-modules/6/rocsolver/default.nix
> @@ -64,8 +83,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags =
>      [
> -      "-DCMAKE_CXX_COMPILER=hipcc"
> -      "-DCMAKE_CXX_FLAGS=-Wno-switch" # Way too many warnings
> +      "-DHIP_CLANG_NUM_PARALLEL_JOBS=4"

This is kinda bodgy and is asking each clang call to use up to 4 cores if it's targeting multiple arches. Helped with there being only a few clang calls that took forever, so parallelism in the main build process wasn't working.

This could cause it to use too many resources because clang isn't aware of a jobserver or anything to keep overall core usage down.
