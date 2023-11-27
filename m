From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: add `genAttrs'`
Date: Mon, 27 Nov 2023 17:30:20 +0000
Message-ID: <270127.rc1406508820@nixpkgs.nixlore.dev>
In-Reply-To: <270127.rc1406501347@nixpkgs.nixlore.dev>
References: <270127@nixpkgs.nixlore.dev> <270127.rc1406501347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270127#discussion_r1406508820
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -651,6 +651,20 @@ rec {
> [...]
> +
> +    Example:
> +       genAttrs' [ {a = 2; b.c = "a" } {a = 1; b.c = "b"} ]
> +          (i: i.b.c) (i: i.a)
> +       => { a = 2; b = 1; }
> +
> +    Type:
> +      genAttrs' :: [ a ] -> (a -> String) -> (a -> Any) -> AttrSet

Yet another alternative is

```
genAttrs' :: [ a ] -> (a -> Attrs) -> Attrs
```

This more compact, more powerful, and you can still read that a name and value are computed.

```nix
genAttrs' [ {a = 2; b.c = "a" } {a = 1; b.c = "b"} ]
  (i: { ${i.b.c} = i.a; })
```

while also allowing filtering behavior:

```nix
genAttrs' [ {a = 2; b.c = "a" } {a = 1; b.c = "b"} ]
  (i: optionalAttrs (i.a > 1) { ${i.b.c} = i.a; })
```

or multiple keys per item

```nix
genAttrs' [ {a = 2; b.c = "a" } {a = 1; b.c = "b"} ]
  (i: {
    ${i.b.c} = i.a;
    "${i.b.c}-squared" = i.a * i.a;
  })
```
