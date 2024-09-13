From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ml-dtypes: 0.4.0 -> 0.5.0
Date: Fri, 13 Sep 2024 22:15:49 +0000
Message-ID: <341642.rc1759568679@nixpkgs.nixlore.dev>
In-Reply-To: <341642.rc1759567475@nixpkgs.nixlore.dev>
References: <341642@nixpkgs.nixlore.dev> <341642.rc1759567475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341642#discussion_r1759568679
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -29,20 +32,21 @@ buildPythonPackage rec {
> [...]
> -      --replace "numpy~=1.26.0" "numpy" \
> -      --replace "numpy==2.0.0rc1" "numpy" \
> -      --replace "setuptools~=68.1.0" "setuptools"
> +      --replace-fail "numpy>=1.21.2" "numpy" \
> +      --replace-fail "numpy>=1.23.3" "numpy" \
> +      --replace-fail "numpy>=1.26.0" "numpy" \
> +      --replace-fail "numpy>=2.1.0" "numpy" \
> +      --replace-fail "numpy~=2.0" "numpy" \

Yes, they precise a `numpy` version for each python version: https://github.com/jax-ml/ml_dtypes/blob/v0.5.0/pyproject.toml
