From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Sun, 04 Aug 2024 05:29:23 +0000
Message-ID: <329591.rc1703058503@nixpkgs.nixlore.dev>
In-Reply-To: <329591.r2217414917@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev> <329591.r2217414917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#discussion_r1703058503
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -53,7 +55,23 @@ in
> [...]
> +      package = lib.mkOption {
> +        type = lib.types.package;
> +        default = pkgs.fish;
> +        defaultText = lib.literalExpression "pkgs.fish";
> +        apply =
> +          fish:
> +          if fish ? unwrapped then
> +            fish.override { pluginPkgs = cfg.plugins; }

You discarded the plugin that the user originally set in the package, see: https://github.com/NixOS/nixpkgs/blob/9f918d616c5321ad374ae6cb5ea89c9e04bf3e58/nixos/modules/programs/steam.nix#L58
