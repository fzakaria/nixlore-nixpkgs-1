From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 15 Mar 2025 21:50:35 +0000
Message-ID: <367695.rc1997340721@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1978268219@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1978268219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1997340721
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipsparse/default.nix b/pkgs/development/rocm-modules/6/hipsparse/default.nix
> @@ -60,20 +61,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      [
> -      "-DCMAKE_C_COMPILER=hipcc"
> -      "-DCMAKE_CXX_COMPILER=hipcc"
> -      "-DBUILD_CLIENTS_SAMPLES=${if buildSamples then "ON" else "OFF"}"
> +      # FIXME: #define __noinline__ gets hit in https://github.com/ROCm/clr/blame/3f3f3d0f1c01b6ac592dc2bf5c69cf60e18095cf/hipamd/include/hip/amd_detail/host_defines.h#L175
> +      # if we don't use hipcc
> +      # "-DCMAKE_C_COMPILER=hipcc"
> +      # "-DCMAKE_CXX_COMPILER=hipcc"

It's fixed, removing the comments.
