From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Thu, 22 Aug 2024 08:45:57 +0000
Message-ID: <336414.rc1726624967@nixpkgs.nixlore.dev>
In-Reply-To: <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1726624967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,64 @@ rec {
> [...]
> +  if lib.isFunction f0 then
> +    final: prev:
> +      if lib.isFunction (f0 prev) then
> +        # f0 is (final: prev: { ... })
> +        f0 final prev
> +      else
> +        # f0 is (prev: { ... })
> +        f0 prev

```suggestion
      let fPrev = f0 prev;
      if lib.isFunction (f0 prev) then
        # f0 is (final: prev: { ... })
        f0 final prev
      else
        # f0 is (prev: { ... })
        fPrev
```

`f0 prev` may (or may not) be expensive to recompute.
Let's be on the safe side.

I think you could rename `f0` to `f` as well, because there's no ambiguity with other `f`s. Or even `v`, because we don't really know whether `f` is even a function, as in the final case.
