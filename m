From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Mon, 02 Jun 2025 11:43:11 +0000
Message-ID: <410844.rc2120894946@nixpkgs.nixlore.dev>
In-Reply-To: <410844.patch.43fdc9248e6b@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev> <410844.patch.43fdc9248e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#discussion_r2120894946
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -234,9 +234,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  postPatch = (
> -    "substituteInPlace Modules/Core/Wrappers/SWIG/src/python/CMakeLists.txt --replace-fail '''$''{ITK_INCLUDE_DIRS}' ${otb-itk}/include/ITK-${itkMajorMinorVersion}"
> -  );
> +  postPatch = ''
> +    substituteInPlace Modules/Core/Wrappers/SWIG/src/python/CMakeLists.txt \
> +      --replace-fail ''\'''${ITK_INCLUDE_DIRS}' "${otb-itk}/include/ITK-${itkMajorMinorVersion}"
> +
> +    # itkMacro.h is needed to define the legacy vcl_* function.

Can you please move this comment outside of this `postPatch` ?
