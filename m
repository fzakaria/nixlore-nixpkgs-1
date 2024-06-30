From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Sun, 30 Jun 2024 15:08:00 +0000
Message-ID: <323549.rc1660199246@nixpkgs.nixlore.dev>
In-Reply-To: <323549.rc1660178027@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev> <323549.rc1660178027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1660199246
X-GitHub-Login: nrdxp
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

are you refering to `lib.foldl'` or `builtins.foldl'`. I assume the former?
