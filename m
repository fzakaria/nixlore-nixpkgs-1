From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp-swagger: fix tests
Date: Tue, 06 May 2025 08:06:45 +0000
Message-ID: <391551.rc2074946486@nixpkgs.nixlore.dev>
In-Reply-To: <391551.rc2073430006@nixpkgs.nixlore.dev>
References: <391551@nixpkgs.nixlore.dev> <391551.rc2073430006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391551#discussion_r2074946486
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
> @@ -51,6 +51,10 @@ buildPythonPackage rec {
>      "tests/conftest.py"
>    ];
>  
> +  checkPhase = ''
> +    export PYTEST_ADDOPTS="--asyncio_default_fixture_loop_scope=function"
> +  '';
> +

Make sense, anyway it turns out that it wasn't sufficient to fix the tests
