From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: Add runtime dependencies
Date: Wed, 14 Feb 2024 04:51:52 +0000
Message-ID: <287978.rc1488879467@nixpkgs.nixlore.dev>
In-Reply-To: <287978.rc1485567217@nixpkgs.nixlore.dev>
References: <287978@nixpkgs.nixlore.dev> <287978.rc1485567217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287978#discussion_r1488879467
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -131,6 +134,10 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
>      runHook postInstall
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/lib/tandoor-recipes/manage.py --prefix PYTHONPATH : "$PYTHONPATH"
> +  '';

I applied this change because otherwise `nix-build -A tandoor-recipes.tests.runManagePy` *fails.*
