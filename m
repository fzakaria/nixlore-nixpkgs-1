From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdal: 3.8.5 -> 3.9.0
Date: Thu, 30 May 2024 18:40:11 +0000
Message-ID: <311310.rc1621275397@nixpkgs.nixlore.dev>
In-Reply-To: <311310.patch.e18cf4f3cbd2@nixpkgs.nixlore.dev>
References: <311310@nixpkgs.nixlore.dev> <311310.patch.e18cf4f3cbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311310#discussion_r1621275397
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -99,6 +99,12 @@ buildPythonPackage rec {
> [...]
>      # flaky
>      "test_outer_boundless_pixel_fidelity"
> +
> +    # Failing with GDAL 3.9.
> +    # Fixed in https://github.com/rasterio/rasterio/commit/24d0845e576158217f6541c3c81b163d873a994d
> +    # Re-enable in next rasterio update.
> +    "test_create_sidecar_mask"
> +    "test_update_tags"

Why not apply the patch instead?
