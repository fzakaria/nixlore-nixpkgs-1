From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Fri, 02 Aug 2024 12:24:54 +0000
Message-ID: <329591.rc1701777666@nixpkgs.nixlore.dev>
In-Reply-To: <329591@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#discussion_r1701777666
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -53,7 +55,17 @@ in
> [...]
>        };
>  
> -      package = lib.mkPackageOption pkgs "fish" { };
> +      package = lib.mkOption {
> +        type = lib.types.package;
> +        default = pkgs.fish;
> +        defaultText = lib.literalExpression "pkgs.fish";
> +        apply = fish: if fish ? unwrapped then fish.override { pluginPkgs = cfg.plugins; } else fish;

if `programs.fish.package` is unwrapped, should't we wrap it?
