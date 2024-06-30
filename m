From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Sun, 30 Jun 2024 18:25:28 +0000
Message-ID: <323549.rc1660229751@nixpkgs.nixlore.dev>
In-Reply-To: <323549.patch.78b78bdb392e@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev> <323549.patch.78b78bdb392e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1660229751
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -403,6 +403,45 @@ rec {
> [...]
>  
> +  /**
> +    Map, removing null values.
> +
> +    # Type
> +
> +    ```
> +    filterMap :: (a -> b) -> [a] -> [b]

```suggestion
    filterMap :: (a -> (null | b)) -> [a] -> [b]
```

I think we can reasonably convey a bit more info here.

We don't have a real type language, but `|` is for union types in TypeScript and Scala, which is what this is meant to refer to. Other associations with `|` tend to also work.
