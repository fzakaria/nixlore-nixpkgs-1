From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:08:07 +0000
Message-ID: <367695.rc1981364726@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.f92ffe985434@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.f92ffe985434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981364726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -152,16 +152,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> -      # Build all targets supported by rocBLAS. When updating search for TARGET_LIST_ROCM
> -      # in https://github.com/ROCmSoftwarePlatform/rocBLAS/blob/develop/CMakeLists.txt
> -      # and select the line that matches the current nixpkgs version of rocBLAS.
> -      # Should likely use `rocmPackages.clr.gpuTargets`.
> -      "-DAMDGPU_TARGETS=gfx803;gfx900;gfx906:xnack-;gfx908:xnack-;gfx90a:xnack+;gfx90a:xnack-;gfx940;gfx941;gfx942;gfx1010;gfx1012;gfx1030;gfx1100;gfx1101;gfx1102"
> -    ]
> +    ++ optionals rocmSupport (
> +      with rocmPackages;

nit: we don't necessarily need to use with here
