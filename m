From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shapely_1_8: disable failing test
Date: Wed, 31 Jul 2024 16:04:01 +0000
Message-ID: <331285.rc1698763797@nixpkgs.nixlore.dev>
In-Reply-To: <331285.patch.3ccf2367daca@nixpkgs.nixlore.dev>
References: <331285@nixpkgs.nixlore.dev> <331285.patch.3ccf2367daca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331285#discussion_r1698763797
X-GitHub-Login: l0b0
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

Is there an upstream issue, so that we can eventually remove this line?
