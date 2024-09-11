From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Wed, 11 Sep 2024 14:29:54 +0000
Message-ID: <325479.rc1754754967@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1754754967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,98 @@ rec {
> [...]
> +    ```
> +    # Pseudo code
> +    let
> +      #               final      prev
> +      #                 ↓          ↓
> +      OverlayFn :: ( { ... } -> { ... } -> { ... } );
> +    in
> +      composeManyExtensions :: [ OverlayFn ] -> OverlayFn

This is not a list, so it should not use the list literal syntax.
The Haskell designers should have asked themselves what `foo :: [t1, t2]` means and not add that gimmick to the language. Fortunately we can learn from their mistakes.

```suggestion
      composeManyExtensions :: ListOf OverlayFn -> OverlayFn
```

```suggestion
      composeManyExtensions :: List OverlayFn -> OverlayFn
```
