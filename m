From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 09:06:26 +0000
Message-ID: <411958.rc2182263409@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2182253872@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2182253872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2182263409
X-GitHub-Login: Zaczero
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

I don't have a preference here. It just looked better because extensionNames below uses postgresql. There are 2 ways to do the same thing and perhaps postgresql should be removed and all its usage should be replaced with cfg.finalPackage (which is more descriptive).
