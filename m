From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Sat, 25 Jul 2026 23:07:30 +0000
Message-ID: <339195.rc3651242777@nixpkgs.nixlore.dev>
In-Reply-To: <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r3651242777
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -575,9 +613,22 @@ in
> [...]
> +                pg-str = s: "'${builtins.replaceStrings ["'"] ["''"] s}'";
> +                name = database.name;
> +                options = lib.mapAttrsToList (k: v: "${k} = ${
> +                  if elem (toLower k) ["owner" "template" "tablespace"] then (pg-ident v)
> +                  else if elem (toLower k) ["connection limit" "oid"] then "${v}" # int
> +                  else (pg-str v) # for ["encoding" "strategy" "locale" "lc_collate" "lc_ctype" "icu_locale" "icu_rules" "locale_provider" "collation_version"]
> +                }") database.withOptions;
> +                optionsStr = if builtins.length options > 0 then "WITH " + lib.concatStringsSep " " options else "";

```suggestion
                optionsStr = if builtins.length options > 0 then lib.concatStringsSep " " options else "";
```

`WITH` is optional, so we can avoid the concatenation.
