From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Mon, 16 Oct 2023 16:08:01 +0000
Message-ID: <261315.rc1360911679@nixpkgs.nixlore.dev>
In-Reply-To: <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1360911679
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -78,21 +98,11 @@ in stdenv.mkDerivation rec {
> [...]
> -
> -    sed -i 's:compiler=.*:compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++:' \
> -       $out/share/openmpi/mpic++-wrapper-data.txt
> -  '' + lib.optionalString fortranSupport ''
> -
> -    sed -i 's:compiler=.*:compiler=${gfortran}/bin/${gfortran.targetPrefix}gfortran:'  \
> -       $out/share/openmpi/mpifort-wrapper-data.txt
> +    # Default compilers should be identical to the compilers at build time

That throws a lot of warnings now, since it also tries to substitute the symlinked files.
