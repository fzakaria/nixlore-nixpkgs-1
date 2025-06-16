From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.9.0 -> 2.9.2
Date: Mon, 16 Jun 2025 09:34:46 +0000
Message-ID: <417043.rc2149497078@nixpkgs.nixlore.dev>
In-Reply-To: <417043.rc2149436743@nixpkgs.nixlore.dev>
References: <417043@nixpkgs.nixlore.dev> <417043.rc2149436743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417043#discussion_r2149497078
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -161,16 +156,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      if [ -f "cmake/modules/FindEXPAT.cmake" ]; then
>        rm cmake/modules/FindEXPAT.cmake
>      fi
>  
>      # Fix resources folder location on macOS
> -    substituteInPlace src/PrusaSlicer.cpp \
> -      --replace "#ifdef __APPLE__" "#if 0"
> +    substituteInPlace src/CLI/Setup.cpp \

oh god super-slicer.... Yeah, that is a bit broken.... Fixing that needs some work...
