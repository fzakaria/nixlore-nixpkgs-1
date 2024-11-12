From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Tue, 12 Nov 2024 17:22:04 +0000
Message-ID: <354874.rc1838498499@nixpkgs.nixlore.dev>
In-Reply-To: <354874.patch.4000c16495bb@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.patch.4000c16495bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1838498499
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -823,6 +823,57 @@ rec {
> [...]
> +  */
> +  flattenAttrs = attrs:
> +    let
> +      op = acc: n:
> +        let
> +          v = attrs.${n};
> +          x =
> +            if (lib.isAttrs v)

Would be nice to make the predicate configurable

```suggestion
            if (pred v)
```
