From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quantum-espresso: 6.6 -> 7.2
Date: Wed, 29 Nov 2023 09:04:19 +0000
Message-ID: <270650.rc1408966000@nixpkgs.nixlore.dev>
In-Reply-To: <270650.patch.50fc2bfb8bbb@nixpkgs.nixlore.dev>
References: <270650@nixpkgs.nixlore.dev> <270650.patch.50fc2bfb8bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270650#discussion_r1408966000
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38866,9 +38866,12 @@ with pkgs;
>  
>    pymol = callPackage ../applications/science/chemistry/pymol { };
>  
> -  quantum-espresso = callPackage ../applications/science/chemistry/quantum-espresso { };
> -
> -  quantum-espresso-mpi = callPackage ../applications/science/chemistry/quantum-espresso { useMpi = true; };
> +  quantum-espresso = callPackage ../applications/science/chemistry/quantum-espresso {
> +    hdf5 = hdf5.override {

This is already defined ad `hdf5-fortran`. You could just use `hdf5-fortran` directly as an input for quantum-espresso
