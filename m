From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Fri, 15 Nov 2024 13:45:17 +0000
Message-ID: <354874.rc1843793883@nixpkgs.nixlore.dev>
In-Reply-To: <354874.rc1838500552@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.rc1838500552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1843793883
X-GitHub-Login: roberth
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

> If the predicate is true it adds the mapped value to `accumulator` (a list)

Seems that it could be optimized a bit then. Lists are quite inefficient because they don't have an efficient append.

`concatMapAttrs` + a recursive call is sufficient for a whole bunch of attribute set transformations. If you need context from the parent, you can pass it down as a parameter in the recursive call. No need for a list that way.
