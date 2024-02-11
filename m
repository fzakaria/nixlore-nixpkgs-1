From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: Add runtime dependencies
Date: Sun, 11 Feb 2024 10:33:28 +0000
Message-ID: <287978.rc1485567217@nixpkgs.nixlore.dev>
In-Reply-To: <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
References: <287978@nixpkgs.nixlore.dev> <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287978#discussion_r1485567217
X-GitHub-Login: ambroisie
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

This is already done in `installPhase`, see line 128 on this commit.
