From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.broadcom_sta: add patch to compile on Kernel 6.12
Date: Wed, 27 Nov 2024 07:31:53 +0000
Message-ID: <359484.rc1860073236@nixpkgs.nixlore.dev>
In-Reply-To: <359484.rc1859993736@nixpkgs.nixlore.dev>
References: <359484@nixpkgs.nixlore.dev> <359484.rc1859993736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359484#discussion_r1860073236
X-GitHub-Login: j0hax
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

Good idea. I also changed the URL from Manjaro's repository to a primary source (a Gist posted by the patch author).
