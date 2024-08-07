From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Wed, 07 Aug 2024 03:08:28 +0000
Message-ID: <331384.rc1706323483@nixpkgs.nixlore.dev>
In-Reply-To: <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1706323483
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1200,12 +1232,12 @@ rec {
> [...]
> -            if isAttrs value && cond value
> -            then recurse (path ++ [ name ]) value
> -            else f (path ++ [ name ]) value);
> +      recurse = path: value:
> +        if isAttrs value && cond value
> +        then mapAttrs (n: v: recurse (path ++ [n]) v) value
> +        else if isList value && cond value
> +        then imap0 (i: v: recurse (path ++ [(toString i)]) v) value

```suggestion
        then imap0 (i: v: recurse (path ++ [i]) v) value
```

Otherwise we can't distinguish between `{ "0" = 1; }` and `[ 1 ]` when recursing, because both would have `"0"` in the path. Passing through the integer without converting to a string makes it clear that integer path entries come from lists.
