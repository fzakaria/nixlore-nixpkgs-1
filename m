From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Tue, 12 Nov 2024 17:14:11 +0000
Message-ID: <354874.rc1838487975@nixpkgs.nixlore.dev>
In-Reply-To: <354874.patch.4000c16495bb@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.patch.4000c16495bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1838487975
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

I think we should choose a different name.

When reading flattenAttrs i would think of something like:

```nix
    flattenAttrs { a.b.c.d = "e"; }
    => { "a.b.c.d" = "e"; }
```

It **only** flattens. 

But your function removes information. Going in the other way with something like `expandAttrs` as the inverse of your function is impossible.
