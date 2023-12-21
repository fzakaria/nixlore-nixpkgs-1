From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `filterAttrsRecursive` improvements, `filterAttrsRecursiveTopDown` and `filterAttrsRecursiveBottomUp`
Date: Thu, 21 Dec 2023 14:17:50 +0000
Message-ID: <275753.rc1434132638@nixpkgs.nixlore.dev>
In-Reply-To: <275753.patch.0a94eb3569ea@nixpkgs.nixlore.dev>
References: <275753@nixpkgs.nixlore.dev> <275753.patch.0a94eb3569ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275753#discussion_r1434132638
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -419,18 +419,44 @@ rec {
> [...]
> +    An alias for [`filterAttrsRecursiveTopDown`](#function-library-lib.attrsets.filterAttrsRecursiveTopDown).
> +  */
> +  filterAttrsRecursive = filterAttrsRecursiveTopDown;
>  
> -  /* Filter an attribute set recursively by removing all attributes for
> -     which the given predicate return false.
> +  /*
> +    Filter an attribute set recursively by removing all attributes for which the given predicate returns `false`.

This is the defining feature of this function, so I'd put it early.

```suggestion

    Unlike `filterAttrsRecursiveBottomUp`, the value passed to the predicate function is unfiltered.

```
