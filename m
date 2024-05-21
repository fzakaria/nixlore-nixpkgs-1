From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Tue, 21 May 2024 11:39:21 +0000
Message-ID: <312268.rc1608172822@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1607907735@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1607907735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1608172822
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -110,6 +110,16 @@ in
> [...]
>  
> +    fontPackages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      default = config.fonts.packages;
> +      defaultText = lib.literalExpression "fonts.packages";
> +      example = lib.literalExpression "with pkgs; [ source-han-sans ]";
> +      description = ''
> +        Font packages to use in Steam, it is helpful for Asian users to add CJK fonts.

thx
