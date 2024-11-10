From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gdal: disable flaky tests; fix darwin
Date: Sun, 10 Nov 2024 17:45:55 +0000
Message-ID: <354783.rc1835748647@nixpkgs.nixlore.dev>
In-Reply-To: <354783.rc1835626460@nixpkgs.nixlore.dev>
References: <354783@nixpkgs.nixlore.dev> <354783.rc1835626460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354783#discussion_r1835748647
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -252,37 +264,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # ZIP does not support timestamps before 1980
> +      "test_sentinel2_zipped"
> +      # tries to call unwrapped executable
> +      "test_SetPROJAuxDbPaths"
> +      # failing for unknown reason
> +      # https://github.com/OSGeo/gdal/pull/10806#issuecomment-2362054085
> +      "test_ogr_gmlas_billion_laugh"
> +    ]

Probably a good idea, but we should check if our list contains anything that is not marked as flaky upstream. We could also ask if they'd consider disabling these tests by default instead.
