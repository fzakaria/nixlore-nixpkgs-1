From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Mon, 08 Jul 2024 09:42:48 +0000
Message-ID: <325479.rc1668324884@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1668324884
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -341,13 +353,34 @@ rec {
> [...]
> +
> +    : Each overlay function takes two arguments, `final` and `prev`, and returns an attribute set.
> +      - `final` is the result of the fixed-point function, with all overlays applied.
> +      - `prev` is the result of the previous overlay function.
> +
> +    `final`
> +
> +    : The initial value for the fixpoint iteration.

<!--
```suggestion
    : The fixpoint when the overlays are evaluated with [`fix`](#function-library-lib.fixedPoints.fix).
```
-->
```suggestion
    : The return value of the original function that is extended by the overlays `f` and `g`.
      If `composeManyExtensions extensions` is itself used in a composition of overlays, then any overlays that precede it can be considered to be part of "the original function".
```
