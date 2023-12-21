From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `filterAttrsRecursive` improvements, `filterAttrsRecursiveTopDown` and `filterAttrsRecursiveBottomUp`
Date: Thu, 21 Dec 2023 14:21:15 +0000
Message-ID: <275753.rc1434137204@nixpkgs.nixlore.dev>
In-Reply-To: <275753.patch.0a94eb3569ea@nixpkgs.nixlore.dev>
References: <275753@nixpkgs.nixlore.dev> <275753.patch.0a94eb3569ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275753#discussion_r1434137204
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -419,18 +419,44 @@ rec {
> [...]
> +    - Only include the attribute if the predicate returns `true` for this attribute.
> +    - If the attribute is included and its value is an attribute set itself,
> +      replace it with the result of calling `filterAttrsRecursiveTopDown` on it.
>  
> -     Type:
> -       filterAttrsRecursive :: (String -> Any -> Bool) -> AttrSet -> AttrSet
> +    Compared to [`filterAttrsRecursiveBottomUp`](#function-library-lib.attrsets.filterAttrsRecursiveBottomUp):
> +    - This function allows the predicate to stop the recursion based on the value.

Doesn't that depend on the strictness of the predicate? A predicate that only looks at the name is useful and not strict in `v`, so I don't see why it would be evaluated.
