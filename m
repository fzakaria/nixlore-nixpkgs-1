From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Thu, 22 Aug 2024 12:05:52 +0000
Message-ID: <336414.rc1726929706@nixpkgs.nixlore.dev>
In-Reply-To: <336414.rc1726619831@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.rc1726619831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1726929706
X-GitHub-Login: roberth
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

There is. Here's an example that returns a function instead of attrs. I wouldn't recommend it, because the function needs to be invoked to be useful, which means these attributes aren't lazy like when you return them directly.

```nix
let
  extendsWith = op: overlay: f: final: let prev = f final; in op prev (overlay final prev)
in

fix
  (extendsWith
    (p: q: x: p x // q x)
    (toExtension (final: prev:
      x:
        let pre = prev x; fin = final x;
        in
          { a = 1; b = pre.a; c = fin.a + x; }))
    (final: x: { a = 0; c = final.a; }))
  42
```
