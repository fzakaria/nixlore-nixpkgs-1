From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Mon, 26 May 2025 15:11:19 +0000
Message-ID: <410844.rc2107538787@nixpkgs.nixlore.dev>
In-Reply-To: <410844.patch.43fdc9248e6b@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev> <410844.patch.43fdc9248e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#discussion_r2107538787
X-GitHub-Login: daspk04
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

Hi @qbisi !

Thanks. [CI](https://logs.ofborg.org/?attempt_id=a508b12c-7cc7-4a93-8a23-7251535b5e09&key=nixos%2Fnixpkgs.410844) seems to fails because `VNL_CONFIG_LEGACY_METHODS 1` is defined at 2 places likely. It already seems to exists at `itk-5.3.0/include/ITK-5.3/vnl/vnl_config.h`.  

May be better to just update it under ITK during build i.e. under `otb-itk`. Just have to update the [`CMakeLists.txt`](https://github.com/InsightSoftwareConsortium/ITK/blob/1fc47c7bec4ee133318c1892b7b745763a17d411/Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeLists.txt#L13C8-L13C33) possibly.

May be just adding it to the `otb-itk` cmakeflgs should be fine:
```
(lib.cmakeBool "VNL_CONFIG_LEGACY_METHODS" true)
```

However I tried to build `otb` based on this branch removing your changes and still seems to build fine for me, then do we then need these changes 🤔
