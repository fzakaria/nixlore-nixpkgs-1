From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 1.3.11 -> 1.4.0
Date: Sat, 28 Sep 2024 09:51:49 +0000
Message-ID: <344664.rc1779455626@nixpkgs.nixlore.dev>
In-Reply-To: <344664.patch.2952c37b3eae@nixpkgs.nixlore.dev>
References: <344664@nixpkgs.nixlore.dev> <344664.patch.2952c37b3eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344664#discussion_r1779455626
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -41,17 +42,13 @@ buildPythonPackage rec {
> [...]
> -    # remove useless import statement requiring distutils to be present at the runtime
> -    substituteInPlace rasterio/rio/calc.py \
> -      --replace-fail "from distutils.version import LooseVersion" ""
> -
>      # relax numpy dependency
>      substituteInPlace pyproject.toml \
> -      --replace-fail "numpy>=2.0.0,<3.0" "numpy"
> +      --replace-fail "numpy>=2" "numpy"

What about `pythonRelaxDeps = [ "numpy" ];`?
