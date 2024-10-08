From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.oldestSupportedReleaseIsAtLeast: rename from bad name
Date: Tue, 08 Oct 2024 23:51:53 +0000
Message-ID: <347258.rc1792627569@nixpkgs.nixlore.dev>
In-Reply-To: <347258.rc1792607930@nixpkgs.nixlore.dev>
References: <347258@nixpkgs.nixlore.dev> <347258.rc1792607930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347258#discussion_r1792627569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -2137,6 +2137,6 @@ rec {
>      "lib.zip is a deprecated alias of lib.zipAttrsWith." zipAttrsWith;
>  
>    # DEPRECATED
> -  cartesianProductOfSets = warnIf (isInOldestRelease 2405)
> +  cartesianProductOfSets = warnIf (oldestSupportedReleaseIsAtLeast 2405)
>      "lib.cartesianProductOfSets is a deprecated alias of lib.cartesianProduct." cartesianProduct;

The difference is that this description includes the policy, whereas mine only describes the mechanism. I think that's a sensible rule of thumb.

The policy should be documented, certainly, but maybe not in the _name_ of the function.

Also, more high level level functions are possible, such as
```nix
foo =
  deprecateForAlternativeIn
    2405
    "use bar instead of foo"
    bar;
# or similar to `mkRenamedOptionModule` iirc, though could be misread
foo = deprecate { old = "package foo"; new = "bar"; sinceRelease 2405; } bar;
```

Also, such a function could both warn and throw if we decide a standard time frame for that.

Anyway, before veering too far off topic, I think we could do with a slightly better named low level function first.
It will save a few brain cycles when developing the higher level ones.
