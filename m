From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 20:13:45 +0000
Message-ID: <406740.rc2101082897@nixpkgs.nixlore.dev>
In-Reply-To: <406740.r2855697661@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.r2855697661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101082897
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/columnar.nix b/pkgs/development/cuda-modules/db/columnar.nix
> @@ -0,0 +1,50 @@
> [...]
> +          column = columns.${columnName} or { };
> +        in
> +        lib.optional (columnName != indexColumn) {
> +          name = columnName;
> +          value = lib.genAttrs rowNames (n: column.${n} or default);
> +        }
> +      ) colNames
> +    );

By filtering earlier, you can use `lib.genAttrs` instead of the combination of `listToAttrs` and `concatMap`.

```suggestion
      colNames =
        lib.filter
          (columnName: columnName != indexColumn)
          (lib.unique (builtins.attrNames columns ++ builtins.attrNames columnDefaults));
    in
    columns
    // lib.genAttrs colNames (
      columnName:
      lib.genAttrs rowNames (n: columns.${columnName}.${n} or columnDefaults.${columnName});
    ) colNames;
```
