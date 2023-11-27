From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: add `genAttrs'`
Date: Mon, 27 Nov 2023 17:20:59 +0000
Message-ID: <270127.rc1406498417@nixpkgs.nixlore.dev>
In-Reply-To: <270127.patch.7bbba3ffda2c@nixpkgs.nixlore.dev>
References: <270127@nixpkgs.nixlore.dev> <270127.patch.7bbba3ffda2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270127#discussion_r1406498417
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -651,6 +651,20 @@ rec {
> [...]
>  
> +  /* Generate an attribute set by mapping over a list of items
> +     Taking two functions, one to apply for the name and one to
> +     apply for the value of the attribute set.
> +
> +    Example:
> +       genAttrs' [ {a = 2; b.c = "a" } {a = 1; b.c = "b"} ]
> +          (i: i.b.c) (i: i.a)

Don't overload `a` and `b`, e.g.:

```suggestion
       genAttrs' [ {p = 2; q.r = "a" } {p = 1; q.r = "b"} ]
          (i: i.q.r) (i: i.p)
```
