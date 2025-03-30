From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sun, 30 Mar 2025 11:47:16 +0000
Message-ID: <394041.rc2020135510@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019374710@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019374710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2020135510
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +        ''
> +        + lib.optionalString (cfg.jwtSecretFile != null) ''
> +          export PGRST_JWT_SECRET="@$CREDENTIALS_DIRECTORY/jwt_secret"
> +        ''
> +        + ''
> +          exec ${lib.getExe pkgs.postgrest} ${configFile}
> +        '';
> +    };

Using `Environment` and PG's `passfile`. Still have to `cp` the passfile to a different location in `script` to avoid the systemd regression, but I like it overall.
