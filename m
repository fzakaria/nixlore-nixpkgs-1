From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: Add runtime dependencies
Date: Sat, 27 Apr 2024 12:02:27 +0000
Message-ID: <287978.rc1581819337@nixpkgs.nixlore.dev>
In-Reply-To: <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
References: <287978@nixpkgs.nixlore.dev> <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287978#discussion_r1581819337
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -155,6 +157,9 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
>  
>      tests = {
>        inherit (nixosTests) tandoor-recipes;
> +      runTandoorRecipes = runCommand "run-${pname}" {} ''
> +        DEBUG_TOOLBAR=0 ${tandoor-recipes}/bin/tandoor-recipes > $out
> +      '';

I don't see what this gets us compared to the NixOS test which is already included. Could you explain the need?
