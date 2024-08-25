From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Sun, 25 Aug 2024 01:52:09 +0000
Message-ID: <331384.rc1730194164@nixpkgs.nixlore.dev>
In-Reply-To: <331384.rc1730121290@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.rc1730121290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1730194164
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1209,6 +1246,41 @@ rec {
> [...]
> +    :::{#map-data-recursive-cond-example .example}
> +    # Map over leaf attributes defined by a condition
> +
> +    Map derivations to their `name` attribute.
> +    Derivatons are identified as attribute sets that contain `{ type = "derivation"; }`.
> +    ```nix
> +    mapDataRecursiveCond
> +      (as: !(as ? "type" && as.type == "derivation"))

This would be

```suggestion
      (as: ! isDerivation as)
```

:wink:
