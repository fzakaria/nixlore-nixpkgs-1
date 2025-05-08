From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Pacakges.fenics-dolfinx: init at 0.9.0.post1
Date: Thu, 08 May 2025 00:04:25 +0000
Message-ID: <404613.rc2078682487@nixpkgs.nixlore.dev>
In-Reply-To: <404613.patch.2bbc507c013b@nixpkgs.nixlore.dev>
References: <404613@nixpkgs.nixlore.dev> <404613.patch.2bbc507c013b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404613#discussion_r2078682487
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics-dolfinx/default.nix b/pkgs/development/python-modules/fenics-dolfinx/default.nix
> @@ -0,0 +1,206 @@
> [...]
> +  fenics-dolfinx,
> +  mpich,
> +}:
> +assert petsc4py.mpiSupport;
> +let
> +  fenicsPackages = petsc4py.petscPackages.overrideScope (
> +    final: prev: {
> +      slepc = final.callPackage slepc4py.override { };

`slepc4py.override`?
