From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: extremely cursed performance optimization for Hydra
Date: Tue, 12 Mar 2024 12:45:26 +0000
Message-ID: <295092.rc1521402202@nixpkgs.nixlore.dev>
In-Reply-To: <295092.rc1521303860@nixpkgs.nixlore.dev>
References: <295092@nixpkgs.nixlore.dev> <295092.rc1521303860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295092#discussion_r1521402202
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.nix b/nixos/lib/make-iso9660-image.nix
> @@ -50,7 +61,7 @@ stdenv.mkDerivation {
>    __structuredAttrs = true;
>  
>    buildCommandPath = ./make-iso9660-image.sh;
> -  nativeBuildInputs = [ xorriso syslinux zstd libossp_uuid ];
> +  nativeBuildInputs = [ xorriso syslinux zstd libossp_uuid squashfsTools ];

Fixed.
