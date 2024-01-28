From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.moltenvk: 1.2.4 -> 1.2.7
Date: Sun, 28 Jan 2024 05:12:11 +0000
Message-ID: <284256.rc1468751993@nixpkgs.nixlore.dev>
In-Reply-To: <284256.rc1468663013@nixpkgs.nixlore.dev>
References: <284256@nixpkgs.nixlore.dev> <284256.rc1468663013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284256#discussion_r1468751993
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

(Unless it’s no longer built by default, then dropping `postPatch` is okay.)
