From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: pkgs.zfs -> config.boot.zfs.package
Date: Tue, 02 Sep 2025 14:32:55 +0000
Message-ID: <401016.rc2316284395@nixpkgs.nixlore.dev>
In-Reply-To: <401016.patch.7b695c5ddc73@nixpkgs.nixlore.dev>
References: <401016@nixpkgs.nixlore.dev> <401016.patch.7b695c5ddc73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401016#discussion_r2316284395
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -691,8 +691,8 @@ in
>        zfsPackage = mkOption {
>          type = types.package;
>          internal = true;
> -        default = pkgs.zfs;
> -        defaultText = literalExpression "pkgs.zfs";
> +        default = config.boot.zfs.package;
> +        defaultText = literalExpression "config.boot.zfs.package";

I can see the argument that, for GRUB, having the newest possible is preferable, since I believe this could make older generations with newer ZFS unbootable. Curious if others have thoughts.
