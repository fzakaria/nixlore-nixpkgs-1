From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.drbd: 9.2.8 -> 9.2.9
Date: Wed, 31 Jul 2024 18:46:56 +0000
Message-ID: <312011.rc1698958219@nixpkgs.nixlore.dev>
In-Reply-To: <312011.rc1609603601@nixpkgs.nixlore.dev>
References: <312011@nixpkgs.nixlore.dev> <312011.rc1609603601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312011#discussion_r1698958219
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -1,12 +1,12 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "drbd";
> +  version = "9.2.9";
>  
>    src = fetchurl {
> -    url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${version}.tar.gz";
> -    hash = "sha256-LqK1lPucab7wKvcB4VKGdvBIq+K9XtuO2m0DP5XtK3M=";
> +    url = "https://pkg.linbit.com//downloads/drbd/9/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

Don't use pname in URLs, just use the string literal.
