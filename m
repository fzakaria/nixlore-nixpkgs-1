From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp-swagger: fix tests
Date: Mon, 05 May 2025 13:15:54 +0000
Message-ID: <391551.rc2073430006@nixpkgs.nixlore.dev>
In-Reply-To: <391551.patch.b2e59b0910ca@nixpkgs.nixlore.dev>
References: <391551@nixpkgs.nixlore.dev> <391551.patch.b2e59b0910ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391551#discussion_r2073430006
X-GitHub-Login: jopejoe1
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

This just overrides the checkPhase to pretty much not doing anything, you probly want to set env to add enviroment variables to the build.


```suggestion
  env.PYTEST_ADDOPTS = "--asyncio_default_fixture_loop_scope=function";

```
