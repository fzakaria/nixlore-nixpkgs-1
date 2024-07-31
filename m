From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shapely_1_8: disable failing test
Date: Wed, 31 Jul 2024 18:54:21 +0000
Message-ID: <331285.rc1698965777@nixpkgs.nixlore.dev>
In-Reply-To: <331285.rc1698763797@nixpkgs.nixlore.dev>
References: <331285@nixpkgs.nixlore.dev> <331285.rc1698763797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331285#discussion_r1698965777
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/1.8.nix b/pkgs/development/python-modules/shapely/1.8.nix
> @@ -64,16 +64,21 @@ buildPythonPackage rec {
> [...]
> -    "test_error_handler_exception"
> -    "test_error_handler"
> -    "test_info_handler"
> -  ];
> +  disabledTests =
> +    [
> +      # started to fail after geos update from 3.11.2 to 3.11.4
> +      "test_parallel_offset_linestring"

shapely 1.8 is old version. I guess it is out of support.
