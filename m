From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Wed, 28 Aug 2024 09:24:59 +0000
Message-ID: <336414.rc1734322511@nixpkgs.nixlore.dev>
In-Reply-To: <336414.rc1726619831@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.rc1726619831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1734322511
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

That looks pretty good.

I might do

```diff
-(a -> a -> b) -> a -> a -> b
+(a1 -> a2 -> b) -> a1 -> a2 -> b
```

but I don't feel all that strongly about it. `a` could just be a supertype of those `a1` and `a2`.
It doesn't have to be that way for `toExtension` actually, but maybe that's ok...

Let's just go with you suggestion :+1:
