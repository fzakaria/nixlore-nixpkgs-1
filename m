From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.dask: 2025.1.0 -> 2025.2.0
Date: Fri, 07 Mar 2025 09:46:56 +0000
Message-ID: <381896.rc1984762618@nixpkgs.nixlore.dev>
In-Reply-To: <381896.rc1983734679@nixpkgs.nixlore.dev>
References: <381896@nixpkgs.nixlore.dev> <381896.rc1983734679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381896#discussion_r1984762618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
> @@ -59,9 +59,112 @@ buildPythonPackage rec {
> [...]
> +  disabledTests =
> +    [
> +      # AttributeError: 'DaskSpectralCube' object has no attribute 'dtype'
> +      "test_key_access_valid"
> +
> +      # For some reason, those tests are failing with "FutureWarning: Can't acquire a memory view of a Dask array."
> +      # without being caught by the `-W ignore::FutureWarning` flag above.
> +      "test_1d_slice_reductions"

I reported the issue upstream: https://github.com/radio-astro-tools/spectral-cube/issues/943
