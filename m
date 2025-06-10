From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firedrake: 2025.4.0.post0 -> 2025.4.1
Date: Tue, 10 Jun 2025 22:29:36 +0000
Message-ID: <414600.rc2138866054@nixpkgs.nixlore.dev>
In-Reply-To: <414600.rc2138862266@nixpkgs.nixlore.dev>
References: <414600@nixpkgs.nixlore.dev> <414600.rc2138862266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414600#discussion_r2138866054
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
> @@ -57,32 +57,21 @@ let
> [...]
> -      # relax build-dependency petsc4py
>        substituteInPlace pyproject.toml --replace-fail \
> -        "petsc4py==3.23.0" "petsc4py"
> -
> -      # These scripts are used by official source distribution only,
> -      # and do not make sense in our binary distribution.
> -      sed -i '/firedrake-\(check\|status\|run-split-tests\)/d' pyproject.toml
> +        "petsc4py==3.23.3" "petsc4py"

upstream firedrake also specify petsc4py==3.23.3 in their build-system scope https://github.com/firedrakeproject/firedrake/blob/8141707ecdb1972c99c8544a102ec4c4dbd75e50/pyproject.toml#L141
