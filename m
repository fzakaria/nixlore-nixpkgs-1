From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.moltenvk: 1.2.4 -> 1.2.7
Date: Sat, 27 Jan 2024 21:56:01 +0000
Message-ID: <284256.rc1468663013@nixpkgs.nixlore.dev>
In-Reply-To: <284256.patch.11b4c5b070d3@nixpkgs.nixlore.dev>
References: <284256@nixpkgs.nixlore.dev> <284256.patch.11b4c5b070d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284256#discussion_r1468663013
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools/default.nix b/pkgs/tools/graphics/vulkan-tools/default.nix
> @@ -61,14 +61,11 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = lib.optionalString stdenv.isDarwin ''
> -    # Modify mac_common.cmake to find the ICD where nixpkgs puts it.
> -    substituteInPlace mac_common.cmake \
> -      --replace MoltenVK/icd/MoltenVK_icd.json MoltenVK_icd.json
> +    # Modify cube/CMakeLists.txt to find the ICD where nixpkgs puts it.
> +    substituteInPlace cube/CMakeLists.txt \
> +      --replace-fail MoltenVK/icd/MoltenVK_icd.json MoltenVK_icd.json

If the ICD is only relevant for the cube demo now, and the cube demo is not being built, then it seems like this can be dropped completely.
