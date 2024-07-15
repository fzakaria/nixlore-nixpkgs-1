From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stp: fix setuptools dependency
Date: Mon, 15 Jul 2024 07:17:25 +0000
Message-ID: <327037.rc1677400602@nixpkgs.nixlore.dev>
In-Reply-To: <327037.rc1677335848@nixpkgs.nixlore.dev>
References: <327037@nixpkgs.nixlore.dev> <327037.rc1677335848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327037#discussion_r1677400602
X-GitHub-Login: numinit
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

Z3 is even slightly easier to control from our side because we can just set CMAKE_INSTALL_PYTHON_PKG_DIR: 

https://github.com/Z3Prover/z3/pull/5729/files#diff-03fa5bcf870844dbf2dc0a66027112e4f0ff0dd5c5cd5a7f946b1567b240be37L98-L121

We'd probably need a patch for STP, it seems like they run Python unconditionally of whether you have the variable set.
