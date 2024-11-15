From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Fri, 15 Nov 2024 12:41:59 +0000
Message-ID: <354874.rc1843705695@nixpkgs.nixlore.dev>
In-Reply-To: <354874.rc1838487975@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.rc1838487975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1843705695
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

> `"a.b.c.d"`

This still removes information, because `concatStringsSep`, the implied behavior, is not injective. Counterexample:

Both of the attribute paths `a.b.c.d` and `"a.b".c.d` map to the attribute name `"a.b.c.d"`.

Injectivity is often not a requirement, but I think you're right that a `flatten` operation should generally preserve all information except the nesting structure.

How to do that here is not obvious, but that can be solved by adding a parameter to make that explicit.

I would suggest to make the type `(List String -> String) -> Attrs -> Attrs`, where the first parameter decides what to do with the attribute path.

Then at least the call sites have a hint what happens, and it makes the function more versatile.
Examples:

- `flattenAttrs (concatStringsSep ".") foo`
- `flattenAttrs last foo`

A rename to something like `flattenAttrPaths` would make it possible to guess the behavior without reading the docs, although the flattening happens to the attrsets, and not the paths, so that would be `joinAttrPaths` or `joinAttrsRecursive` to match another pattern that we have in `lib.attrsets`. (Maybe not `joinAttrs`, which I've proposed [here](https://github.com/NixOS/nixpkgs/pull/201527#discussion_r1025207834))
