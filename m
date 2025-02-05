From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Wed, 05 Feb 2025 13:46:49 +0000
Message-ID: <379406.rc1942975434@nixpkgs.nixlore.dev>
In-Reply-To: <379406.patch.120cb83d3bd8@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.patch.120cb83d3bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1942975434
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -69,6 +78,10 @@ stdenv.mkDerivation rec {
>      ++ lib.optional withScalapack scalapack
>      ++ lib.optional withMumps mumps_par;
>  
> +  propagatedBuildInputs = lib.optional withPetsc4py python3.pkgs.numpy;

Preferably use `python3Packages` over `python3.pkgs`.
