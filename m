From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Sun, 30 Jun 2024 13:12:01 +0000
Message-ID: <323549.rc1660178417@nixpkgs.nixlore.dev>
In-Reply-To: <323549.patch.78b78bdb392e@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev> <323549.patch.78b78bdb392e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1660178417
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -403,6 +403,45 @@ rec {
> [...]
> +    ```
> +
> +    :::
> +  */
> +  filterMap = f:
> +    let g = x: acc:
> +      let y = f x;
> +      in if isNull y then acc else [y] ++ acc;

```suggestion
      in if y == null then acc else [y] ++ acc;
```

Same number of AST nodes, but simpler operations.

```
$ bench -- 'nix eval --impure --expr "let lib = import ./lib; inherit (lib) foldl'\'' range; inherit (builtins) isNull; in foldl'\'' (a: b: a || isNull b) false (range 0 10000000)"';                                   bench -- 'nix eval --impure --expr "let lib = import ./lib; inherit (lib) foldl'\'' range; inherit (builtins) isNull; in foldl'\'' (a: b: a || b == null) false (range 0 10000000)"'
benchmarking nix eval --impure --expr "let lib = import ./lib; inherit (lib) foldl' range; inherit (builtins) isNull; in foldl' (a: b: a || isNull b) false (range 0 10000000)"
time                 2.014 s    (NaN s .. 2.022 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 2.010 s    (2.008 s .. 2.012 s)
std dev              2.497 ms   (1.883 ms .. 2.958 ms)
variance introduced by outliers: 19% (moderately inflated)

benchmarking nix eval --impure --expr "let lib = import ./lib; inherit (lib) foldl' range; inherit (builtins) isNull; in foldl' (a: b: a || b == null) false (range 0 10000000)"
time                 1.938 s    (1.915 s .. 1.952 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 1.941 s    (1.938 s .. 1.944 s)
std dev              3.180 ms   (1.610 ms .. 4.395 ms)
variance introduced by outliers: 19% (moderately inflated)

```
