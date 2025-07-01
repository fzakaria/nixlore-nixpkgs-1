From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Freecad: fix build with vtk 9.5
Date: Tue, 01 Jul 2025 06:24:02 +0000
Message-ID: <421276.rc2176527472@nixpkgs.nixlore.dev>
In-Reply-To: <421276.rc2176520444@nixpkgs.nixlore.dev>
References: <421276@nixpkgs.nixlore.dev> <421276.rc2176520444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421276#discussion_r2176527472
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -119,11 +119,15 @@ freecad-utils.makeCustomizable (
> [...]
> +        url = "https://github.com/FreeCAD/FreeCAD/commit/3d2b7dc9c7ac898b30fe469b7cbd424ed1bca0a2.patch?full_index=1";
> +        hash = "sha256-XCQdv/+dYdJ/ptA2VKrD63qYILyaP276ISMkmWLtT30=";
> +      })
>      ];
>  
>      cmakeFlags = [
>        "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
> -      "-DBUILD_FLAT_MESH:BOOL=ON"

Ah okay fair, would have probably spotted that after diffoscoping the output but this is easier
