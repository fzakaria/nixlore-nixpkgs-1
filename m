From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: Add runtime dependencies
Date: Wed, 14 Feb 2024 10:17:38 +0000
Message-ID: <287978.rc1489231779@nixpkgs.nixlore.dev>
In-Reply-To: <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
References: <287978@nixpkgs.nixlore.dev> <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287978#discussion_r1489231779
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -150,6 +157,12 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
> [...]
>      tests = {
>        inherit (nixosTests) tandoor-recipes;
> +      runTandoorRecipes = runCommand "run-${pname}" {} ''
> +        ${tandoor-recipes}/bin/tandoor-recipes > $out
> +      '';
> +      runManagePy = runCommand "run-${pname}" {} ''
> +        ${tandoor-recipes}/lib/tandoor-recipes/manage.py > $out
> +      '';

The `tandoor-recipes` test already checks that the manage script works, as part of bringing up the module.

Those tests are redundant with that one.
