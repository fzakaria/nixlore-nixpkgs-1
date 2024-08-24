From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.recursiveCollect: init
Date: Sat, 24 Aug 2024 20:25:32 +0000
Message-ID: <331375.rc1730123777@nixpkgs.nixlore.dev>
In-Reply-To: <331375.rc1730123111@nixpkgs.nixlore.dev>
References: <331375@nixpkgs.nixlore.dev> <331375.rc1730123111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331375#discussion_r1730123777
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -872,6 +878,62 @@ rec {
> [...]
> +    `attrs`
> +
> +    : The arbitrary nesting of sets and lists to recursively collect from.
> +
> +    # Type
> +
> +    ```
> +    collect :: (AttrSet -> Bool) -> AttrSet -> [x]

> (regarding Any, ...

and if that doesn't feel right, maybe that's because a function like this would:

```
concatFromData :: (Any -> ListOf a) -> Any -> ListOf a
```

but the predicate function does not produce anything specific beyond a bool, so

```
:: (Any -> Bool) -> Any -> ListOf a
```

but that's just

```
:: (Any -> Bool) -> Any -> ListOf Any
```
