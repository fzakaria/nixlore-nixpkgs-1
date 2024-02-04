From: "jerrita" <jerrita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: add option for flattening rulesetFile
Date: Sun, 04 Feb 2024 02:45:07 +0000
Message-ID: <285813.rc1477166192@nixpkgs.nixlore.dev>
In-Reply-To: <285813.rc1476895245@nixpkgs.nixlore.dev>
References: <285813@nixpkgs.nixlore.dev> <285813.rc1476895245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285813#discussion_r1477166192
X-GitHub-Login: jerrita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -294,7 +294,7 @@ in
>              '') enabledTables)}
>              ${cfg.ruleset}
>              ${lib.optionalString (cfg.rulesetFile != null) ''
> -              include "${cfg.rulesetFile}"
> +              ${builtins.readFile cfg.rulesetFile}

>  rulesetFiles and externalRulsetFiles with the first always requiring to be a store path and the second one not being included during checking

But will this change breaks some existing usecase? `rulesetFiles` will be flattened default after this change.
