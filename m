From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Thu, 22 Aug 2024 08:43:03 +0000
Message-ID: <336414.rc1726619831@nixpkgs.nixlore.dev>
In-Reply-To: <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1726619831
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,64 @@ rec {
> [...]
> +    `f0`
> +    : The function or non-function to convert to an extending function.
> +
> +    # Type
> +
> +    ```
> +    toExtension ::: (a | a -> a | a -> a -> a) -> a -> a -> a
> +    a = AttrSet & !Function

This is a bit more general and accurate.
- Implementation doesn't actually care about attribute sets, and would work equally well for lists, insofar as lists work well for anything.
- Make better use of parametric polymorphism. (`a` felt more like a "top" type, such as `Object` in Java or `unknown` in TypeScript)

```suggestion
    toExtension ::
      (data | b -> data | a -> b -> c) ->
        a -> b -> c
    where data = ! Callable
```
