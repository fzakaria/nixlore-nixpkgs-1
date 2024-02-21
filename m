From: "johannlejeune" <johannlejeune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: 4.4.0 -> 4.5.0
Date: Wed, 21 Feb 2024 13:36:03 +0000
Message-ID: <290398.rc1497568978@nixpkgs.nixlore.dev>
In-Reply-To: <290398.patch.439b5c0fd9da@nixpkgs.nixlore.dev>
References: <290398@nixpkgs.nixlore.dev> <290398.patch.439b5c0fd9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290398#discussion_r1497568978
X-GitHub-Login: johannlejeune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -41,7 +41,7 @@ let
>    };
>  
>    backends = {
> -    inherit freeimage libtiff libpng librsvg libheif;
> +    inherit libtiff libpng librsvg libheif libjxl;

I think you should keep `freeimage` in `backends` because it looks like `backends` lists the available backends in imv, and `withBackends` lists the ones we want to enable
```suggestion
    inherit freeimage libtiff libpng librsvg libheif libjxl;
```
`backends` is then used in the loop below and each backend is either enabled (if it is found in `withBackends`) or disabled (if it is not)
