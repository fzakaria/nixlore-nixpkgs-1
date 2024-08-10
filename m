From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Sat, 10 Aug 2024 21:44:52 +0000
Message-ID: <325479.rc1712749174@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1712749174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,141 @@ rec {
> [...]
> -    `g`
> -
> -    : 2\. Function argument
> +    : Each overlay function takes two arguments, `final` and `prev`, and returns an attribute set.
> +      - `final` is the result of the fixed-point function, with all overlays applied.
> +      - `prev` is the result of the previous overlay function.
>  
>      `final`

> return a single overlay function

`final` is part of the documented return value. 

Repeating it here is confusing.
I'm not sure what to do about it tbh.
If the reader is really studying overlays, and they want to confirm their understanding, then _maybe_ putting the definition of an overlay into the context of this return value is useful to them, but otherwise it's a distraction.
Maybe I was wrong to explain these in #325479? It's best to just refer to the definition of overlay here and be done with it. "Nothing to see here"
