From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiohttp: 3.11.11 -> 3.11.12
Date: Wed, 19 Feb 2025 20:04:09 +0000
Message-ID: <383463.rc1962302656@nixpkgs.nixlore.dev>
In-Reply-To: <383463.patch.476f15b6c2d3@nixpkgs.nixlore.dev>
References: <383463@nixpkgs.nixlore.dev> <383463.patch.476f15b6c2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383463#discussion_r1962302656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -128,6 +127,12 @@ buildPythonPackage rec {
>        "test_close"
>      ];
>  
> +  disabledTestPaths = [
> +    # Imports python-on-whales, which requires dbx (and thus pydantic_1)

That comment is wrong. dbx depends through many, many packages on this one and has an override for pydantic_1 which breaks tests in python-on-whales.
