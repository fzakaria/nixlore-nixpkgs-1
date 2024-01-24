From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Wed, 24 Jan 2024 17:52:08 +0000
Message-ID: <283071.rc1465339984@nixpkgs.nixlore.dev>
In-Reply-To: <283071.rc1463495559@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.rc1463495559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1465339984
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -51,19 +56,29 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optionals fortranSupport [ gfortran ];
>  
> -  configureFlags = lib.optional (!cudaSupport) "--disable-mca-dso"
> +  configureFlags =
> +    [
> +      "--with-ucc=${lib.getDev ucc}"
> +      "--with-ucx=${lib.getDev ucx}"
> +      "--with-ucx-libdir=${lib.getLib ucx}/lib"

Made them explicit `bool` flags, paths discovered by autotools from `buildInputs`
