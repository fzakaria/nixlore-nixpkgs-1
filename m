From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Sun, 16 Mar 2025 07:08:33 +0000
Message-ID: <389678.rc1997505758@nixpkgs.nixlore.dev>
In-Reply-To: <389678.patch.1cde35aa8fd6@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.patch.1cde35aa8fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1997505758
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -92,20 +92,16 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = lib.optional pythonSupport python3Packages.numpy;
>  
> -  patches = [
> -    (replaceVars ./fix-petsc4py-install-prefix.patch {
> -      PYTHON_SITEPACKAGES = python3.sitePackages;
> -    })
> -  ];

I personally think there's an advantage to patches, as they are a bit more specific - for example the `'lib'` string, might be found in future releases in a different place in the file - a place you wouldn't expect and it would cause you wierd bugs that would be very hard to debug.
