From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 18:35:58 +0000
Message-ID: <386368.rc1981955616@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1981955616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,373 @@
> [...]
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "limine" { };
> +
> +    efiSupport = lib.mkEnableOption null // {
> +      default = pkgs.stdenv.hostPlatform.isEfi;
> +      defaultText = lib.literalExpression "pkgs.stdenv.hostPlatform.isEfi";

I think this should have a leading config.
