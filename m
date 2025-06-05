From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 05 Jun 2025 17:21:04 +0000
Message-ID: <406740.rc2129443334@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124365564@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124365564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2129443334
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> [...]
> +        let
> +          default = columnDefaults.${columnName};
> +          column = columns.${columnName} or { };
> +        in
> +        lib.optional (columnName != indexColumn) {
> +          name = columnName;
> +          value = lib.genAttrs rowNames (n: column.${n} or default);
> +        }

True, though stylistically I dislike the repeated use of `or` for `column`; would you accept pushing `column` into the expression so `default` remains in the `let...in` and we have

```nix
value = lib.genAttrs rowNames (n: columns.${columnName}.${n} or default);
```
