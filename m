From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.boolByOr: init
Date: Thu, 07 Dec 2023 23:05:59 +0000
Message-ID: <272764.rc1419751726@nixpkgs.nixlore.dev>
In-Reply-To: <272764.patch.8d3978c14935@nixpkgs.nixlore.dev>
References: <272764@nixpkgs.nixlore.dev> <272764.patch.8d3978c14935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764#discussion_r1419751726
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -275,6 +275,22 @@ rec {
> [...]
> +      description = "boolean (any)";
> +      descriptionClass = "noun";
> +      check = isBool;
> +      merge = loc: defs:
> +        foldl'
> +          (result: def:
> +            # We don't need to worry about ||'s short-circuit behavior influencing strictness,
> +            # because def.value is always evaluated before anyways

```suggestion
            # Under the assumption that .check always runs before merge, we can assume that all defs.*.value
            # have been forced, and therefore we assume we don't introduce order-dependent strictness here
```

Yes we need to worry. Don't take any of this for granted, e.g. we might make types first class.
