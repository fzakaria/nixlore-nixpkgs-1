From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Tue, 10 Jun 2025 06:43:37 +0000
Message-ID: <410844.rc2137041894@nixpkgs.nixlore.dev>
In-Reply-To: <410844.patch.43fdc9248e6b@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev> <410844.patch.43fdc9248e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#discussion_r2137041894
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -234,9 +234,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ''
> +      substituteInPlace Modules/Core/Wrappers/SWIG/src/python/CMakeLists.txt \
> +        --replace-fail ''\'''${ITK_INCLUDE_DIRS}' "${otb-itk}/include/ITK-${itkMajorMinorVersion}"
> +    ''
> +    # Add the header file "vcl_legacy_aliases.h", which defines the legacy vcl_* functions.
> +    # This patch fixes the unreproducible build of OTB on the Btrfs filesystem; see
> +    #  https://github.com/NixOS/nixpkgs/issues/413822
> +    #  https://github.com/NixOS/nixpkgs/pull/410844.

Hi @qbisi  

Sorry may be I wasn't clear, I meant, that add the upstream issue link, so that we can keep a track of upstream issue and remove it later incase there is a fix already in upstream.

https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/issues/2484
