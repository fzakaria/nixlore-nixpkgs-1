From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Tue, 09 Jul 2024 06:13:02 +0000
Message-ID: <325479.rc1669795486@nixpkgs.nixlore.dev>
In-Reply-To: <325479.rc1668329228@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.rc1668329228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1669795486
X-GitHub-Login: hsjobeki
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

I'd prefer the angle brackets because it is consistent with everything else in lib,
