From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Sun, 30 Jun 2024 13:33:33 +0000
Message-ID: <323549.rc1660182366@nixpkgs.nixlore.dev>
In-Reply-To: <323549.rc1660178417@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev> <323549.rc1660178417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1660182366
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -403,6 +403,45 @@ rec {
> [...]
> +    ```
> +
> +    :::
> +  */
> +  filterMap = f:
> +    let g = x: acc:
> +      let y = f x;
> +      in if isNull y then acc else [y] ++ acc;

Also strictness is not an issue. The type tag is compared first, and there won't be any need to evaluate any nested values, because those are only evaluated if the type tag matches, and if it matches, it is Null, which implies no nested values.
