From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Wed, 10 Jul 2024 10:32:32 +0000
Message-ID: <325479.rc1672031675@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1672031675
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,28 +311,68 @@ rec {
> [...]
> +      b = 10;
> +      c = 10;
> +      cPrev = 3;
> +    }
> +    ```
> +    :::
>    */
>    composeExtensions =

@roberth Another idea. composeExtensions is used to implement composeManyExtensions, which takes a list instead of exactly two overlays.
Couldn't we just document composeManyExtensions [], and move composeExtensions into a `let` of `composeManyExtensions` 
All uses cases should be covered with composeManyExtensions ?


like this

```nix
#Maybe for compatibility ?
composeExtensions = f: g: composeManyExtensions [ f g ] 


composeManyExtensions = let
 composeExtensions = ...
in ...
```
