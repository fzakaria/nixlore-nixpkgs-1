From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 01 Apr 2024 18:11:46 +0000
Message-ID: <299409.rc1546664474@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1546664474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,203 @@
> [...]
> +    pow =
> +      base: exponent:
> +      if exponent < 0 then
> +        throw "lib.network.pow: Exponent cannot be negative."
> +      else if exponent == 0 then
> +        1
> +      else
> +        fold (x: y: y * base) base (range 2 exponent);

`foldl'` runs in constant space.

Should we be concerned about performance soon?

```suggestion
        foldl' (acc: _: acc * base) base (range 2 exponent)
```

`acc` is typically used for "accumulator"

`_` signifies that we're ignoring that parameter.


Maybe factor out a function for iterated application? I couldn't find one in the existing library. The list stuff here is a bit of a distraction.

You could also fold the `exponent == 0` case into the fold based implementation by starting with an accumulator of 1.

```suggestion
        foldl' (acc: _: acc * base) 1 (range 1 exponent)
```
