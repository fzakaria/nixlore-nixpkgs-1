From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 12:00:39 +0000
Message-ID: <386368.rc1981271677@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1981171188@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1981171188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1981271677
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,271 @@
> [...]
> +      defaultText = lib.literalExpression "pkgs.stdenv.hostPlatform.isEfi";
> +      description = ''
> +        Whether or not to install the limine EFI files.
> +      '';
> +    };
> +
> +    efiInstallAsRemovable = lib.mkEnableOption null // {
> +      default = true;

In my opinion, it should default to `!efi.canTouchEfiVariables` to prevent unbootable configurations. So systems where we can't touch EFI vars, we would install to EFI/BOOT so the firmware would still find it
