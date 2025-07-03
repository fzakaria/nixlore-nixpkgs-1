From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 09:07:44 +0000
Message-ID: <411958.rc2182266055@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2182253872@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2182253872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2182266055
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

IIUC, they are exactly the same. This is in the `let` block on top, and a few lines down there is also a reference to `postgresql` instead of `cfg.finalPackage`.

Should we strictly switch to `cfg.finalPackage` for both?
