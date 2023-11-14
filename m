From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amd-libflame: fix various build errors
Date: Tue, 14 Nov 2023 12:09:22 +0000
Message-ID: <267237.rc1392491459@nixpkgs.nixlore.dev>
In-Reply-To: <267237.rc1391781865@nixpkgs.nixlore.dev>
References: <267237@nixpkgs.nixlore.dev> <267237.rc1391781865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267237#discussion_r1392491459
X-GitHub-Login: markuskowa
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

I mean: the cmake script requires the aocl utils to be provided and refuses to build if not provided. However, if it can not find the library it just ignores the problem and keeps going. That's what I am surprised about.
