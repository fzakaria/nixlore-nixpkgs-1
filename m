From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add concatMapAttrsToList
Date: Wed, 29 Jan 2025 11:37:34 +0000
Message-ID: <369146.rc1933725506@nixpkgs.nixlore.dev>
In-Reply-To: <369146.patch.b9bcf7c5fd29@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev> <369146.patch.b9bcf7c5fd29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146#discussion_r1933725506
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1094,6 +1094,44 @@ rec {
> [...]
> +
> +    : Attribute set to map over.
> +
> +    # Type
> +
> +    ```
> +    # FIXME
> +    concatMapAttrsToList :: (String -> a -> b) -> AttrSet -> [b]

Could even be.
So the `a` is more clear.
```suggestion
    concatMapAttrsToList :: (String -> a -> [b]) -> { ${key} :: a } -> [b]
```
