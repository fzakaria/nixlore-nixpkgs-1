From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 12:36:08 +0000
Message-ID: <394041.rc2019788636@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019374710@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019374710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019788636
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

> Could we somehow use Envirionment instead?

Probably not `Environment`, because of the `$CREDENTIALS_DIRECTORY`. It seems like all other services make use of that in `script` and friends as well.

But, PostgREST's config syntax supports reading from environment variables, so I should be able to move that to the config file, now that we go with `pgpassfile`.
