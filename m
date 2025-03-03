From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 21:20:33 +0000
Message-ID: <367695.rc1978244023@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978244023
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblas/default.nix b/pkgs/development/rocm-modules/6/hipblas/default.nix
> @@ -63,13 +85,16 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags =
>      [
> -      "-DCMAKE_C_COMPILER=hipcc"
> -      "-DCMAKE_CXX_COMPILER=hipcc"
> +      "-DCMAKE_BUILD_TYPE=Release"
> +      "-DCMAKE_CXX_COMPILER=${lib.getBin clr}/bin/hipcc"

nitpick: This can be `${lib.getExe' clr "hipcc"}`
