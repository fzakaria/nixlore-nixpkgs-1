From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stp: fix setuptools dependency
Date: Mon, 15 Jul 2024 05:49:44 +0000
Message-ID: <327037.rc1677335848@nixpkgs.nixlore.dev>
In-Reply-To: <327037.patch.6be4dbd223c2@nixpkgs.nixlore.dev>
References: <327037@nixpkgs.nixlore.dev> <327037.patch.6be4dbd223c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327037#discussion_r1677335848
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/stp/default.nix b/pkgs/applications/science/logic/stp/default.nix
> @@ -26,7 +37,13 @@ stdenv.mkDerivation rec {
> [...]
> 
> -  buildInputs = [ boost zlib minisat cryptominisat python3 ];
> +  buildInputs = [
> +    boost
> +    zlib
> +    minisat
> +    cryptominisat
> +    (python3Packages.python.withPackages (p: [ p.setuptools ]))

`distutils` is a native build input to determine the installation destination so ideally the Python binding's CMake file should be patched to skip it altogether.
