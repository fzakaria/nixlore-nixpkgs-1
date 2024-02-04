From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: add option for flattening rulesetFile
Date: Sun, 04 Feb 2024 06:51:08 +0000
Message-ID: <285813.rc1477189671@nixpkgs.nixlore.dev>
In-Reply-To: <285813.patch.e686847d2064@nixpkgs.nixlore.dev>
References: <285813@nixpkgs.nixlore.dev> <285813.patch.e686847d2064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285813#discussion_r1477189671
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -294,7 +307,11 @@ in
>              '') enabledTables)}
>              ${cfg.ruleset}
>              ${lib.optionalString (cfg.rulesetFile != null) ''
> -              include "${cfg.rulesetFile}"
> +              ${if cfg.rulesetFileFlatten then

This [string interpolation](https://nixos.org/manual/nix/stable/language/string-interpolation#string-interpolation) can be removed (together with the outer `''`).
