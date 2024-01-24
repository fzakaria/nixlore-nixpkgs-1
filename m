From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Wed, 24 Jan 2024 17:54:15 +0000
Message-ID: <283071.rc1465342336@nixpkgs.nixlore.dev>
In-Reply-To: <283071.patch.1dbe55c93fe9@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.patch.1dbe55c93fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1465342336
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -51,19 +64,28 @@ stdenv.mkDerivation rec {
> [...]
> +      (lib.withFeature true "ucx")
> +
> +      (lib.enableFeature (!cudaSupport) "mca-dso")
> +      (lib.withFeatureAs cudaSupport "cuda" cudaPackages.cuda_cudart)
> +      (lib.enableFeature cudaSupport "dlopen")
> +
> +      (lib.withFeatureAs stdenv.isLinux "pmix" (lib.getDev pmix))
> +      (lib.withFeatureAs stdenv.isLinux "pmix-libdir" "${lib.getLib pmix}/lib")

Motivation: prevents autoconfigure from guessing stuff.
Didn't migrate all of the flags because out of scope. The ones migrated I had already touched for other reasons
