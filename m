From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 03 Sep 2024 10:56:17 +0000
Message-ID: <339195.rc1741855626@nixpkgs.nixlore.dev>
In-Reply-To: <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r1741855626
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -574,9 +615,25 @@ in
> [...]
> +                    else if toLower k == "template" then "${v}"
> +                    else "'${v}'"
> +                  }") database.withOptions;
> +                  optionsStr = if builtins.length options > 0 then "WITH " + lib.concatStringsSep " " options else "";
> +                in
> +                ''
> +                  $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${name}'" | grep -q 1 || $PSQL -tAc "CREATE DATABASE \"${name}\" ${optionsStr}"
> +                ''

Or this one:

```suggestion
                let
                  name = database.name;
                  options = lib.mapAttrsToList (k: v: "${k} = ${
                    if toLower k == "owner" then "\\\"${v}\\\""
                    else if toLower k == "template" then "${v}"
                    else "'${v}'"
                  }") database.withOptions;
                  optionsStr = if builtins.length options > 0 then "WITH " + lib.concatStringsSep " " options else "";
                in
                ''
                  $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${name}'" | grep -q 1 || $PSQL -tAc "CREATE DATABASE \"${name}\" ${optionsStr}"
                ''
```
