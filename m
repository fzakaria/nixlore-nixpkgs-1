From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Wed, 28 May 2025 19:00:42 +0000
Message-ID: <400938.rc2112562264@nixpkgs.nixlore.dev>
In-Reply-To: <400938.patch.2d255fd8316a@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev> <400938.patch.2d255fd8316a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#discussion_r2112562264
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xow_dongle-firmware/package.nix b/pkgs/by-name/xo/xow_dongle-firmware/package.nix
> @@ -4,36 +4,48 @@
> [...]
> -  version = "2017-07";
> +  version = "0-unstable-2025-04-22";
>  
> -  dontConfigure = true;
> -  dontBuild = true;
> -
> -  src = fetchurl {
> +  xow_dongle = fetchurl {

I think this change might trigger IFD (import-from-derivation). I guess the right thing would be to use `srcs`: https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-src
