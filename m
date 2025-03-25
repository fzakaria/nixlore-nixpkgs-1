From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.dask: 2025.2.0 -> 2025.3.0
Date: Tue, 25 Mar 2025 16:17:41 +0000
Message-ID: <391973.rc2012469928@nixpkgs.nixlore.dev>
In-Reply-To: <391973.rc2010017161@nixpkgs.nixlore.dev>
References: <391973@nixpkgs.nixlore.dev> <391973.rc2010017161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391973#discussion_r2012469928
X-GitHub-Login: daspk04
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

Thanks, I have added a [PR](https://github.com/opendatacube/odc-loader/pull/6)

So the `loader` part seems like being moved from `odc-stac` to a separate module, so have to wait for next release likely.  Meanwhile I can add `stac-loader` to nixpkgs and corresponding patch once this is merged.
