From: "jerrita" <jerrita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: add option for flattening rulesetFile
Date: Sat, 03 Feb 2024 00:53:54 +0000
Message-ID: <285813.rc1476900874@nixpkgs.nixlore.dev>
In-Reply-To: <285813.rc1476895245@nixpkgs.nixlore.dev>
References: <285813@nixpkgs.nixlore.dev> <285813.rc1476895245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285813#discussion_r1476900874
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

That is to say, if the rulesetFile uses a store path, it can be flattened normally. Otherwise it might not have the permission? But I wondered how can the otherwise method `include` work in this circumstance?
