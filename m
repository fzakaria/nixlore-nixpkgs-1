From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Fri, 06 Jun 2025 04:52:46 +0000
Message-ID: <410844.c2948078257@nixpkgs.nixlore.dev>
In-Reply-To: <410844@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2948078257
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vcl_* is defined directly in "${otb-itk}/include/ITK-5.3/vcl_legacy_aliases.h" it will be included in "vcl_compiler.h" header when MACRO VNL_CONFIG_LEGACY_METHODS is defined, I guess the build failure indicate that "vcl_compiler.h" is included once before without VNL_CONFIG_LEGACY_METHODS defined. That might explain why "vcl_legacy_aliases.h" is not included and vcl_* is not defined.
> 
> So the final fixup is to just include "vcl_legacy_aliases.h" in "otbMosaicFunctors.h" directly.

Hi @qbisi !

Can you  please add the below to [otb-itk-cmake](https://github.com/qbisi/nixpkgs/blob/18319288de56c95525d4707372387521275f0110/pkgs/by-name/ot/otb/package.nix#L125) to confirm if only adding this fixes the issue ?
 ```
(lib.cmakeBool "VNL_CONFIG_LEGACY_METHODS" true)
```

I'm not sure if you checked my earlier reviewed comment, but my guess is that `VNL_CONFIG_LEGACY_METHODS` is set as 0 by default during ITK build step so if it needs to be enabled, then enabling it should probably should fix this issue, but I might be wrong. [c.f](https://github.com/InsightSoftwareConsortium/ITK/blob/1fc47c7bec4ee133318c1892b7b745763a17d411/Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeLists.txt#L13C8-L13C33)

Please check by enabling it first, if it still doesn't fix then adding the header file directly to OTB should be fine .
