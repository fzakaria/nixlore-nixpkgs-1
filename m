From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 09:10:52 +0000
Message-ID: <411958.rc2182273560@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2182253872@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2182253872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2182273560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -72,7 +72,7 @@ let
>    );
>  
>    configFileCheck = pkgs.runCommand "postgresql-configfile-check" { } ''
> -    ${cfg.package}/bin/postgres -D${configFile} -C config_file >/dev/null
> +    ${postgresql}/bin/postgres -D${configFile} -C config_file >/dev/null

> There are 2 ways to do the same thing and perhaps postgresql should be removed and all its usage should be replaced with cfg.finalPackage (which is more descriptive).

Yeah, let's do that. Let's move the definition of `postgresql = ` into the `default` part of `finalPackage` - and then only use the latter throughout!
