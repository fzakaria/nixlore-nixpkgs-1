From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:16:09 +0000
Message-ID: <406740.rc2125099041@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124356968@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124356968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125099041
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> [...]
> +    );
> +
> +  # ∷ ColumnName ⇒ (AttrsOf Any) ⇒ (AttrsOf Column) ⇒ (AttrsOf Column)
> +  defaults =
> +    indexColumn: columnDefaults: columns:
> +    let
> +      rowNames = builtins.attrNames columns.${indexColumn};
> +      colNames = lib.unique (builtins.attrNames columns ++ builtins.attrNames columnDefaults);

But are we sure it's faster? Can we claim it's clearer?
