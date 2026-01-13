From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Tue, 13 Jan 2026 21:49:48 +0000
Message-ID: <365953.rc2688236966@nixpkgs.nixlore.dev>
In-Reply-To: <365953.rc2688176037@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.rc2688176037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r2688236966
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -143,7 +143,8 @@ let
>  in
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  name = "nvidia-${if useFabricmanager then "dc" else "x11"}-${version}${nameSuffix}";
> +  name = "${finalAttrs.pname}-${finalAttrs.version}${nameSuffix}";

nameSuffix already includes the kernel version
