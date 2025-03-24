From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.dask: 2025.2.0 -> 2025.3.0
Date: Mon, 24 Mar 2025 17:44:46 +0000
Message-ID: <391973.rc2010661910@nixpkgs.nixlore.dev>
In-Reply-To: <391973.rc2010017161@nixpkgs.nixlore.dev>
References: <391973@nixpkgs.nixlore.dev> <391973.rc2010017161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391973#discussion_r2010661910
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odc-stac/default.nix b/pkgs/development/python-modules/odc-stac/default.nix
> @@ -39,6 +39,15 @@ buildPythonPackage rec {
> [...]
> +  # https://github.com/dask/dask/issues/11843
> +  postPatch = ''
> +    substituteInPlace odc/loader/_builder.py \
> +      --replace-fail \
> +        "from dask.base import quote, tokenize" \
> +        "from dask.base import tokenize; from dask.core import quote"
> +  '';
> +

Thanks, feel free to ping me there (or when you will have made a release).
