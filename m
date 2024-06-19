From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.babel: adopt; modernize
Date: Wed, 19 Jun 2024 01:26:12 +0000
Message-ID: <319168.rc1645275390@nixpkgs.nixlore.dev>
In-Reply-To: <319168.patch.6a8d070c52be@nixpkgs.nixlore.dev>
References: <319168@nixpkgs.nixlore.dev> <319168.patch.6a8d070c52be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319168#discussion_r1645275390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
> @@ -29,9 +29,9 @@ buildPythonPackage rec {
> [...]
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
> 
> -  propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [ pytz ];
> +  dependencies = lib.optionals (pythonOlder "3.9") [ pytz ];
> 
>    # including backports.zoneinfo for python<3.9 yields infinite recursion
>    doCheck = pythonAtLeast "3.9";

And this can go as well.
