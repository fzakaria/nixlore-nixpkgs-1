From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.broadcom_sta: add patch to compile on Kernel 6.12
Date: Wed, 27 Nov 2024 06:09:00 +0000
Message-ID: <359484.rc1859993736@nixpkgs.nixlore.dev>
In-Reply-To: <359484.patch.18a80ee43c6b@nixpkgs.nixlore.dev>
References: <359484@nixpkgs.nixlore.dev> <359484.patch.18a80ee43c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359484#discussion_r1859993736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -66,7 +76,9 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = kernel.moduleBuildDependencies;
>  
> -  patches = map (patch: "${rpmFusionPatches}/${patch}") patchset;
> +  patches = map (patch: "${rpmFusionPatches}/${patch}") patchset ++ [
> +    "${manjaro-patches}/017-linux612.patch"

Why not use `fetchpatch2` with https://gitlab.manjaro.org/packages/extra/broadcom-wl-dkms/-/raw/9675acde490a9cbc5eb93aacafc1295e0658a77c/017-linux612.patch ?
