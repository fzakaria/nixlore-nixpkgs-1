From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.migrant-{core,sqlite-simple,hdbc,postgresql-simple}: unbreak
Date: Fri, 16 May 2025 18:14:11 +0000
Message-ID: <407430.rc2093493596@nixpkgs.nixlore.dev>
In-Reply-To: <407430.patch.ca0a68187bbc@nixpkgs.nixlore.dev>
References: <407430@nixpkgs.nixlore.dev> <407430.patch.ca0a68187bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407430#discussion_r2093493596
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -595,6 +595,16 @@ self: super:
> [...]
> +  # https://github.com/tdammers/migrant/pull/5
> +  migrant-core = doJailbreak super.migrant-core;
> +  migrant-sqlite-simple = doJailbreak super.migrant-sqlite-simple;
> +  migrant-hdbc = doJailbreak super.migrant-hdbc;
> +  migrant-postgresql-simple = addTestToolDepends [
> +    pkgs.postgresql
> +    pkgs.postgresqlTestHook
> +  ] (doJailbreak super.migrant-postgresql-simple);

To create databases in the tests, you need SUPERUSER privileges:

```suggestion
  migrant-postgresql-simple = lib.pipe super.migrant-postgresql-simple [
    (overrideCabal {
      preCheck = ''
        postgresqlTestUserOptions="LOGIN SUPERUSER"
      '';
    })
    (addTestToolDepends [
      pkgs.postgresql
      pkgs.postgresqlTestHook
    ])
    doJailbreak
  ];
```
