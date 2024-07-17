From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 17:28:55 +0000
Message-ID: <327966.rc1681433673@nixpkgs.nixlore.dev>
In-Reply-To: <327966.rc1681384626@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.rc1681384626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681433673
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -573,6 +679,13 @@ in
>                ''}
>                rm -f "${cfg.dataDir}/.first_startup"
>              fi
> +          '' + optionalString cfg.upgrade.enable ''
> +            if test -e "${cfg.dataDir}/.post_upgrade"; then
> +              ${optionalString cfg.upgrade.runAnalyze ''
> +                vacuumdb --port=${toString cfg.settings.port} --all --analyze-in-stages

I think so, the tests should be using sockets. This is similar to the `$PSQL` call above
