From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 03 Sep 2024 10:55:49 +0000
Message-ID: <339195.rc1741855063@nixpkgs.nixlore.dev>
In-Reply-To: <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r1741855063
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -462,7 +498,12 @@ in
> [...]
>      assertions = map ({ name, ensureDBOwnership, ... }: {
> -      assertion = ensureDBOwnership -> elem name cfg.ensureDatabases;
> +      assertion = ensureDBOwnership -> any (db:
> +        if builtins.isString db then
> +          db == name
> +        else
> +          db.name == name
> +      ) cfg.ensureDatabases;

Would then mean you don't need this `if`:

```suggestion
      assertion = ensureDBOwnership -> any (db: db.name == name) cfg.ensureDatabases;
```
