From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Thu, 25 Jul 2024 00:46:43 +0000
Message-ID: <329591.rc1690628331@nixpkgs.nixlore.dev>
In-Reply-To: <329591.r2198029655@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev> <329591.r2198029655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#discussion_r1690628331
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -53,7 +55,24 @@ in
> [...]
> +            pluginPkgs = with pkgs.fishPlugins; [
> +              autopair
> +              fifc
> +              done
> +            ];
> +          }
> +        '';
> +        apply = fishWrapper: fishWrapper.override { pluginPkgs = cfg.plugins; };

What  if user set`cfg.package` as an unwrapped fish? What if user set `cfg.package` as an already overrided fishWrapper?

see: https://github.com/NixOS/nixpkgs/blob/18c8da898c60e1e4a3612cd22137f255b1d87cca/nixos/modules/programs/steam.nix#L58
