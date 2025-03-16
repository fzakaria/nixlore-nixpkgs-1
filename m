From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Sun, 16 Mar 2025 07:40:24 +0000
Message-ID: <389678.rc1997511317@nixpkgs.nixlore.dev>
In-Reply-To: <389678.rc1997504249@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.rc1997504249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1997511317
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -92,20 +92,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  postPatch =
> -    ''
> -      patchShebangs ./lib/petsc/bin
> -    ''
> -    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      substituteInPlace config/install.py \
> -        --replace /usr/bin/install_name_tool ${cctools}/bin/install_name_tool

yes, it is an old patch for petsc, and it will raise error if you use --replace-fail.
now the install.py will just use install_name_tool in system path.
so no need to patch this.
