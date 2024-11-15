From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Fri, 15 Nov 2024 13:35:38 +0000
Message-ID: <354874.rc1843779427@nixpkgs.nixlore.dev>
In-Reply-To: <354874.rc1838487975@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.rc1838487975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1843779427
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

@roberth this is a duplicate implementation/feature-set of https://github.com/NixOS/nixpkgs/pull/221608

I think we should merge `collect'` which is the smallest common denominator here.
