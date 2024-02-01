From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: disable sixel for darwin to unbreak package
Date: Thu, 01 Feb 2024 22:58:19 +0000
Message-ID: <285663.rc1475277221@nixpkgs.nixlore.dev>
In-Reply-To: <285663.patch.e89f61f917a0@nixpkgs.nixlore.dev>
References: <285663@nixpkgs.nixlore.dev> <285663.patch.e89f61f917a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285663#discussion_r1475277221
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -24,7 +24,9 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-bufFiyqRsn4eG57bKn42p5cyX+Z7oiz/USZvg9YOvHA=";
>  
> -  buildFeatures = [ "sixel" ];
> +  # Crashes at runtime on darwin with:
> +  # Library not loaded: .../out/lib/libsixel.1.dylib
> +  buildFeatures = [] ++ lib.optionals (! stdenv.isDarwin) [ "sixel" ];

```suggestion
  buildFeatures = lib.optionals (!stdenv.isDarwin) [ "sixel" ];
```
