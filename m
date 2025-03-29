From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 09:13:56 +0000
Message-ID: <394041.rc2019758931@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019374710@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019374710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019758931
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

PostgREST supports all libpq parameters, and thus already supports [`PGPASSFILE`](https://www.postgresql.org/docs/current/libpq-pgpass.html).

I just didn't want to require users providing the password in that file format and didn't know how to use systemd's credentials stuff, while also modifying the file to *be* in that format.

Although, on a new day... maybe requiring that format isn't too bad? It seems like the most simple entry would be:

```
*:*:*:*:password
```

It seems like [`roundcube`](https://github.com/NixOS/nixpkgs/blob/5a57b8bdfc07e33cf19c0a98a2579ee026d5c64c/nixos/modules/services/mail/roundcube.nix#L62-L75) does the same.
