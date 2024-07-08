From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Mon, 08 Jul 2024 09:46:03 +0000
Message-ID: <325479.rc1668329228@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1668329228
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -341,13 +353,34 @@ rec {
> [...]
>      ```
> -    composeManyExtensions : [packageSet -> packageSet -> packageSet] -> packageSet -> packageSet -> packageSet
> -                              ^final        ^prev         ^overrides     ^final        ^prev         ^overrides
> +    # Pseudo code
> +    let
> +      OverlayFn :: ( { ... } -> { ... } -> { ... } );
> +    in
> +      composeManyExtensions :: [ OverlayFn ] -> { ... } -> { ... } -> { ... }

"concat" for overlays is how I think about it.

```suggestion
      composeManyExtensions :: [ OverlayFn ] -> OverlayFn
```

Pet peeve: let's not copy Haskell's mistakes; use a simpler and unambiguous syntax. It's not a list of types after all.

```suggestion
      composeManyExtensions :: List OverlayFn -> OverlayFn
```
