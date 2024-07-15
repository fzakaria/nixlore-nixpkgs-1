From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stp: fix setuptools dependency
Date: Mon, 15 Jul 2024 07:10:20 +0000
Message-ID: <327037.rc1677394217@nixpkgs.nixlore.dev>
In-Reply-To: <327037.rc1677335848@nixpkgs.nixlore.dev>
References: <327037@nixpkgs.nixlore.dev> <327037.rc1677335848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327037#discussion_r1677394217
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

IMHO with `python_install_dir` passed to CMake, we should be able to skip firing up Python:

https://github.com/stp/stp/blob/2.3.3/bindings/python/stp/CMakeLists.txt#L47-L61

The same for Z3 I suppose.
