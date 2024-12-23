From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.basedmypy: init at 2.8.1
Date: Mon, 23 Dec 2024 12:44:01 +0000
Message-ID: <364818.rc1895715378@nixpkgs.nixlore.dev>
In-Reply-To: <364818.rc1895186319@nixpkgs.nixlore.dev>
References: <364818@nixpkgs.nixlore.dev> <364818.rc1895186319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364818#discussion_r1895715378
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basedmypy/default.nix b/pkgs/development/python-modules/basedmypy/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    tomli
> +  ] ++ lib.flatten (lib.attrValues optional-dependencies);
> +
> +  disabledTests =
> +    [ ]
> +    ++ lib.optionals (pythonAtLeast "3.12") [
> +      # requires distutils
> +      "test_c_unit_test"

If I add distutils to `nativeCheckInputs`, build crashes with `Skipping analyzing "distutils": module is installed, but missing library stubs or py.typed marker.` (`distutils` stubs are in `types-setuptools` which should already be installed) during the `buildPhase`
