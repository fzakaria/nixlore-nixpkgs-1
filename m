From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Sat, 10 Aug 2024 21:56:06 +0000
Message-ID: <325479.rc1712756551@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1712756551
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,141 @@ rec {
> [...]
> +    The following usage of `lib.fixedPoints.composeManyExtensions` without `lib.extends` demonstrates overlays as an atomic concept.
> +    In nixpkgs however, it is required to use `lib.extends` such that the original function becomes part of the fixed point as shown in the next example.
> +
> +    ```nix
> +    let
> +      # Each overlay function has 'final' and 'prev' as arguments.
> +      overlayA = final: prev: {
> +        b = final.c; # The final value of c after overlayB

```suggestion
        b = final.c; # The final value of c after applying all overlays
```

It could be extended further. An overlay has no knowledge of other overlays; just `prev` and `final`.
