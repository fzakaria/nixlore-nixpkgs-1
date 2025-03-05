From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 14:00:44 +0000
Message-ID: <367695.rc1981464582@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981464582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/mivisionx/default.nix b/pkgs/development/rocm-modules/6/mivisionx/default.nix
> @@ -115,37 +117,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        --replace "miopen     PATHS \''${ROCM_PATH} QUIET" "miopen PATHS ${miopen} QUIET" \
>        --replace "\''${ROCM_PATH}/include/miopen/config.h" "${miopen}/include/miopen/config.h"
>  
>      # Properly find turbojpeg
> -    substituteInPlace amd_openvx/cmake/FindTurboJpeg.cmake \
> +    substituteInPlace cmake/FindTurboJpeg.cmake \
>        --replace "\''${TURBO_JPEG_PATH}/include" "${libjpeg_turbo.dev}/include" \
>        --replace "\''${TURBO_JPEG_PATH}/lib" "${libjpeg_turbo.out}/lib"

Should be switched to replace-fail
