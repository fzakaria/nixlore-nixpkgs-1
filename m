From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: extremely cursed performance optimization for Hydra
Date: Tue, 12 Mar 2024 11:31:16 +0000
Message-ID: <295092.rc1521303860@nixpkgs.nixlore.dev>
In-Reply-To: <295092.patch.77536af43b44@nixpkgs.nixlore.dev>
References: <295092@nixpkgs.nixlore.dev> <295092.patch.77536af43b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295092#discussion_r1521303860
X-GitHub-Login: pennae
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

that's a bit sketchy. might be better to callPackage make-squashfs in a shared binding and take nativeBuildInputs as well as buildCommand from there instead of duplicating parts of them entirely.
