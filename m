From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Wed, 26 Jun 2024 03:42:23 +0000
Message-ID: <322042.rc1653883782@nixpkgs.nixlore.dev>
In-Reply-To: <322042.rc1652694137@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.rc1652694137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1653883782
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -47,16 +56,58 @@ buildPythonPackage rec {
> [...]
> +  # modules and results in an import error. By changing the directory to
> +  # 'tests' the build directory is no long available and python will import
> +  # from the installed output in the nix store which does contain the C/C++
> +  # python modules.
> +  preCheck = ''
> +    cd tests
> +  '';
> +

I think it's better to leave it in the tests directory. We don't have to append any extra paths to the disabled tests and pytest will automatically find all the tests.
