From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:25:13 +0000
Message-ID: <367695.rc1981390131@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981390131
X-GitHub-Login: SuperSandro2000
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

Do we want to use nIX_BUILD_CORES and limit it up to 4 cores?
