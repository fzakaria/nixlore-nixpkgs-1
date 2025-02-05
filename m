From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Wed, 05 Feb 2025 14:53:26 +0000
Message-ID: <379406.rc1943094498@nixpkgs.nixlore.dev>
In-Reply-To: <379406.rc1942970911@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.rc1942970911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1943094498
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -67,29 +69,22 @@ stdenv.mkDerivation rec {
>      "--with-metis-dir=${metis}"
>      "--with-parmetis=1"
>      "--with-parmetis-dir=${parmetis}"
> +  ] ++ lib.optionals petsc-withp4est [
> +    "--with-p4est=1"
> +    "--with-zlib-include=${zlib.dev}/include"
> +    "--with-zlib-lib=[-L${zlib}/lib,-lz]"

Yes we can. But for petsc, the bracket syntax have avoided the use of space, So there is no need to set __structuredAttrs=true here.
