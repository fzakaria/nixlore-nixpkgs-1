From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generic-extlinux-compatible: add mirroredBoots option
Date: Wed, 04 Sep 2024 10:03:28 +0000
Message-ID: <335131.rc1743440919@nixpkgs.nixlore.dev>
In-Reply-To: <335131.rc1742711889@nixpkgs.nixlore.dev>
References: <335131@nixpkgs.nixlore.dev> <335131.rc1742711889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335131#discussion_r1743440919
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -72,11 +96,25 @@ in
> [...]
>  
>        boot.loader.generic-extlinux-compatible.populateCmd = "${populateBuilder} ${builderArgs}";
> +
> +      assertions = [
> +        {
> +          assertion = cfg.mirroredBoots != [ ];
> +          message = "You must not remove all elements from option "
> +            + "'boot.loader.generic-extlinux-compatible.mirroredBoots', otherwise the system will not be bootable.";

Thanks for this suggestion!
