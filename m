From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 05 Jun 2025 17:17:29 +0000
Message-ID: <406740.rc2129427059@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124356968@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124356968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2129427059
X-GitHub-Login: ConnorBaker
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

- `unique` has $O(n^2)$ complexity
- `attrNames` has $O(n)$ complexity because it allocates a new array
- `(++)` has $O(n)$ complexity because it allocates a new array
- `(//)` has $O(n)$ complexity (https://github.com/NixOS/nix/blob/2afc84fddf463b22196aeb70587bc0c9259e330f/src/libexpr/eval.cc#L1937)

So the first one has complexity $O(n^2) + 3 \cdot O(n)$ and the second one has complexity $2 \cdot O(n)$, from what I understand.

I think the second one is about as clear, and if it's not, I think a comment about what we want the operation to do (give the lexicographically sorted, unique attribute names across `columnDefaults` and `columns`) should be sufficient.
