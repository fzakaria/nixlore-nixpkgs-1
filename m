From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Fri, 15 Nov 2024 12:21:42 +0000
Message-ID: <354874.rc1843684933@nixpkgs.nixlore.dev>
In-Reply-To: <354874.rc1838500552@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.rc1838500552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1843684933
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -823,6 +823,57 @@ rec {
> [...]
> +    ```nix
> +    flattenAttrs { a.b.c.d = "e"; one.two.three.four.five = 6; foo.bar = null; }
> +    => { d = "e"; five = 6; bar = null; }
> +    ```
> +
> +    :::
> +  */
> +  flattenAttrs = attrs:

This function reminds me of [`collect`](https://noogle.dev/f/lib/collect).

It iterates recursively over attribute values. If the predicate is true it adds the mapped value to `accumulator` (a list)

Its a mixture of `mapAttrsRecursiveCond` and `collect`

We have this open PR https://github.com/NixOS/nixpkgs/pull/221608 that adds `collect'` which implements what you want.
