From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amd-libflame: fix various build errors
Date: Tue, 14 Nov 2023 12:32:18 +0000
Message-ID: <267237.rc1392519684@nixpkgs.nixlore.dev>
In-Reply-To: <267237.rc1391781865@nixpkgs.nixlore.dev>
References: <267237@nixpkgs.nixlore.dev> <267237.rc1391781865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267237#discussion_r1392519684
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/amd-libflame/default.nix b/pkgs/development/libraries/science/math/amd-libflame/default.nix
> @@ -37,15 +37,15 @@ stdenv.mkDerivation rec {
>    buildInputs = [ amd-blis aocl-utils ];
>  
>    cmakeFlags = [
> -    "-DLIBAOCLUTILS_LIBRARY_PATH=${lib.getLib aocl-utils}/lib"
> +    "-DLIBAOCLUTILS_LIBRARY_PATH=${lib.getLib aocl-utils}/lib/libaoclutils.so"

I see, it does check that the blas library has the correct path, for example (but only when testing is enabled). I found the cmake script quite inconsistent which made it hard to track down where the errors were :p
