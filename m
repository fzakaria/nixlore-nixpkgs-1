From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Tue, 17 Oct 2023 01:29:29 +0000
Message-ID: <261315.rc1361410272@nixpkgs.nixlore.dev>
In-Reply-To: <261315.rc1360911679@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.rc1360911679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1361410272
X-GitHub-Login: Madouura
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

Weird. I thought I put ``2>/dev/null`` at the end. I'll fix that.
