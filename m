From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.boolByOr: init
Date: Thu, 07 Dec 2023 23:18:24 +0000
Message-ID: <272764.rc1419758893@nixpkgs.nixlore.dev>
In-Reply-To: <272764.patch.8d3978c14935@nixpkgs.nixlore.dev>
References: <272764@nixpkgs.nixlore.dev> <272764.patch.8d3978c14935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764#discussion_r1419758893
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -275,6 +275,22 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    anyBool = mkOptionType {

Not sure I like `allBool`, which would be for the "and" behavior.
How about `enableBool`? It corresponds quite well to the typical "enable" scenario where `default = false;` and everyone just sets a default prio `true` if they need it, and duplicates merge happily.

The only name that's "high level" like `anyBool` I can think of now is this one. Maybe it's too high level.

```suggestion
    enableBool = mkOptionType {
```

If you don't like it, I think my preferred name would be the opposite of `boolAnd` (but not by a large margin). The pragmatic:

```suggestion
    boolOr = mkOptionType {
```

And to dump my last ideas...

The middle ground:

```suggestion
    boolByOr = mkOptionType {
```

or the explicit:

```suggestion
    boolMergedByOr = mkOptionType {
```
