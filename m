From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stp: fix setuptools dependency
Date: Mon, 15 Jul 2024 06:57:49 +0000
Message-ID: <327037.rc1677383869@nixpkgs.nixlore.dev>
In-Reply-To: <327037.rc1677335848@nixpkgs.nixlore.dev>
References: <327037@nixpkgs.nixlore.dev> <327037.rc1677335848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327037#discussion_r1677383869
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

Thanks for the confirmation. I ended up doing this for z3: https://github.com/NixOS/nixpkgs/pull/327052/files

I'll do it for this too.
