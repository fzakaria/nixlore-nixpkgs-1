From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Thu, 22 Aug 2024 22:33:24 +0000
Message-ID: <336414.rc1728002140@nixpkgs.nixlore.dev>
In-Reply-To: <336414.rc1726619831@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.rc1726619831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1728002140
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,64 @@ rec {
> [...]
> +    `f0`
> +    : The function or non-function to convert to an extending function.
> +
> +    # Type
> +
> +    ```
> +    toExtension ::: (a | a -> a | a -> a -> a) -> a -> a -> a
> +    a = AttrSet & !Function

What do you think about this?

```suggestion
    toExtension ::
      (a
      | a -> b
      | a -> a -> b
      ) ->
      a -> a -> b
    where b = ! Callable
    If a = b = AttrSet, toExtension returns an extending function.
```

The following example demonstrate the situation in which `a = List` and `b = AttrSet`:
```nix
toExtension { a = 1; b = 2; c = null; }
=> final: prev: { a = 1; b = 2; c = null; }
```
```nix
toExtension (prev: { a = 1; b = elemAt prev 0; c = null; })
=> final: prev: { a = 1; b = elemAt prev 0;  c = null; }
```
```nix
toExtension (final: prev: { a = 1; b = elemAt prev 0; c = (elemAt final 0) + 1; })
=> final: prev: { a = 1; b = elemAt prev 0;  c = (elemAt final 0) + 1; }
```

We could replicate the documented examples with custom `fix'` and `extends'`:

```nix
elemAt = lib.elemAt

findFirst = lib.findFirst

toExtension = lib.toExtension

zipAttrsWith = lib.zipAttrsWith

recover = x: [ x.a x.b x.c ]

update' = lSet: rSet: zipAttrsWith (name: findFirst (x: x != null) null) [ rSet lSet ]

fix' = f: let x = f (recover x); in x

extends' = g: f: final: update' (f final) (g final (recover (f final)))

fix' (final: { a = 0; b = null; c = elemAt final 0; })
=> { a = 0; b = null; c = 0 }

fix' (extends' (toExtension { a = 1; b = 2; c = null; }) (final: { a = 0; b = null; c = elemAt final 0; }))
=> { a = 1; b = 2; c = 1; }

fix' (extends' (toExtension (prev: { a = 1; b = elemAt prev 0; c = null; })) (final: { a = 0; b = null; c = (elemAt final 0) + 1; }))
=> { a = 1; b = 0; c = 2; }
```
