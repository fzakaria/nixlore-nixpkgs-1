From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Mon, 15 Jan 2024 18:58:53 +0000
Message-ID: <281001.rc1452678440@nixpkgs.nixlore.dev>
In-Reply-To: <281001.rc1451824477@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.rc1451824477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1452678440
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -376,6 +367,26 @@ in
> [...]
> +      # types.str does not coerce from packages, like `sievePipeBinScriptDirectory`.
> +      type = types.attrsOf (types.oneOf [ types.str types.package ]);
> +      default = {};
> +      example = literalExpression ''
> +        {
> +          sieve = "file:~/sieve;active=~/.dovecot.sieve";
> +        }
> +      '';

There isn't, it's just not necessary if it's just a simple expression that can't be evaluated any further afaik :P Keep it if you want.
