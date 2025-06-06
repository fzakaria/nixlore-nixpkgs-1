From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Fri, 06 Jun 2025 10:56:53 +0000
Message-ID: <410844.rc2131985289@nixpkgs.nixlore.dev>
In-Reply-To: <410844.rc2107538787@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev> <410844.rc2107538787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#discussion_r2131985289
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -234,9 +234,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  );
> +  postPatch = ''
> +    substituteInPlace Modules/Core/Wrappers/SWIG/src/python/CMakeLists.txt \
> +      --replace-fail ''\'''${ITK_INCLUDE_DIRS}' "${otb-itk}/include/ITK-${itkMajorMinorVersion}"
> +
> +    # Macro VNL_CONFIG_LEGACY_METHODS is needed to define the legacy vcl_* function.
> +    sed -i '/#include "vnl\/vnl_matrix.h"/a #define VNL_CONFIG_LEGACY_METHODS 1' Modules/Core/Mosaic/include/otbMosaicFunctors.h
> +  '';

This patched otb-itk will not result in a reproduceble otb build. 
vcl_compiler.h will be included only once and it might be included before "otbMosaicFunctors.h" without VNL_CONFIG_LEGACY_METHODS being defined due to unpredicted sorting order of header files.
So the only solution is to just include "vcl_legacy_aliases.h" directly in "otbMosaicFunctors.h".

In fact, otb source use "vcl_legacy_aliases.h" directly in most of its test case, i guess the dev might missed this  "vcl_legacy_aliases.h" in "otbMosaicFunctors.h" and they will happily adopt this change by adding "vcl_legacy_aliases.h" to "otbMosaicFunctors.h".
