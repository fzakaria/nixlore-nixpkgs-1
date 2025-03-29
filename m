From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 17:05:01 +0000
Message-ID: <394041.rc2019860046@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019374710@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019374710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019860046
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

> Probably not `Environment`, because of the `$CREDENTIALS_DIRECTORY`.

This is available as `%d` in unit files, so that would work.

Unfortunately, I am currently hitting https://github.com/systemd/systemd/issues/29435. systemd creates the pgpass file with mode 440, and libpq complains about that - it doesn't want it to be group-readable.
