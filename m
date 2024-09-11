From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Wed, 11 Sep 2024 14:22:51 +0000
Message-ID: <325479.rc1754729425@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1754729425
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,98 @@ rec {
> [...]
>  
> -    `final`
> +    ```
> +    # Pseudo code
> +    let
> +      #               final      prev
> +      #                 ↓          ↓
> +      OverlayFn :: ( { ... } -> { ... } -> { ... } );

This isn't a valid type statement. (It'd be `OverlayFn :: Type`, but that's not useful, and we haven't actually defined `Type`, so let's just not go here.)

```suggestion
      OverlayFn = { ... } -> { ... } -> { ... };
```

I've also removed the unnecessary parentheses that made it look more complicated than it is.
