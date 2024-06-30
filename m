From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Sun, 30 Jun 2024 18:14:41 +0000
Message-ID: <323549.rc1660228337@nixpkgs.nixlore.dev>
In-Reply-To: <323549.rc1660178027@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev> <323549.rc1660178027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1660228337
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -403,6 +403,45 @@ rec {
> [...]
> +
> +    :::
> +  */
> +  filterMap = f:
> +    let g = x: acc:
> +      let y = f x;
> +      in if isNull y then acc else [y] ++ acc;
> +    in lib.foldr g [];

Good question. I think in this case we don't need the `lib.foldl'` improvement, because we don't need to "evaluating `[]` first" does nothing.

Normally it is a good idea to use `lib` instead of `builtins`, but in this case we don't need it, and we can squeeze a tiny bit of extra performance. It really only makes sense for functions in a heavily used and/or performance critical library like `lib`  to even consider to use the `builtins` function instead of the usually better `lib`.
