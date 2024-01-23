From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Tue, 23 Jan 2024 16:11:55 +0000
Message-ID: <283071.rc1463534352@nixpkgs.nixlore.dev>
In-Reply-To: <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1463534352
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -29,21 +42,38 @@ stdenv.mkDerivation  rec {
> [...]
> +      "--enable-shared"
> +      "--with-pm=${withPmStr}"
> +    ]
> +    ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
> +      "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
> +      "FCFLAGS=-fallow-argument-mismatch"
> +    ]
> +    ++ lib.optionals withSlurm [

This should be better called  `withPmi2Slurm`. Mpich also has a configure option `--with-slurm`, which probably does something else(?)
