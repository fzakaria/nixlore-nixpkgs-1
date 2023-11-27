From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: add `genAttrs'`
Date: Mon, 27 Nov 2023 17:23:47 +0000
Message-ID: <270127.rc1406501347@nixpkgs.nixlore.dev>
In-Reply-To: <270127.patch.7bbba3ffda2c@nixpkgs.nixlore.dev>
References: <270127@nixpkgs.nixlore.dev> <270127.patch.7bbba3ffda2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270127#discussion_r1406501347
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -651,6 +651,20 @@ rec {
> [...]
> +
> +    Example:
> +       genAttrs' [ {a = 2; b.c = "a" } {a = 1; b.c = "b"} ]
> +          (i: i.b.c) (i: i.a)
> +       => { a = 2; b = 1; }
> +
> +    Type:
> +      genAttrs' :: [ a ] -> (a -> String) -> (a -> Any) -> AttrSet

A denotationally equivalent function would be

```diff
-genAttrs' :: [ a ] -> (a -> String) -> (a -> Any) -> AttrSet
+genAttrs' :: [ a ] -> (a -> { name :: String; value :: a}) -> AttrSet
```

However, operationally, the latter can use a let binding to share computation between the two attributes.
The prior can not share a variable that depends on the `a`.
