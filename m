From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 02:42:51 +0000
Message-ID: <315149.rc1616512649@nixpkgs.nixlore.dev>
In-Reply-To: <315149.patch.1652a914fd32@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev> <315149.patch.1652a914fd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#discussion_r1616512649
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -104,8 +104,9 @@ in {
>  
>      fontPackages = lib.mkOption {
>        type = lib.types.listOf lib.types.package;
> -      default = config.fonts.packages;
> -      defaultText = lib.literalExpression "fonts.packages";
> +      # `fonts.packages` is a list of paths now, filter out which are not packages
> +      default = builtins.filter (p: lib.types.package.check p) config.fonts.packages;
> +      defaultText = lib.literalExpression "builtins.filter (p: lib.types.package.check p) fonts.packages";

nit
```suggestion
      defaultText = lib.literalExpression "builtins.filter (p: lib.types.package.check p) config.fonts.packages";
```
