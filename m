From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Tue, 10 Jun 2025 06:55:32 +0000
Message-ID: <410844.rc2137062143@nixpkgs.nixlore.dev>
In-Reply-To: <410844.patch.43fdc9248e6b@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev> <410844.patch.43fdc9248e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#discussion_r2137062143
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -234,9 +234,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  );
> +  postPatch =
> +    ''
> +      substituteInPlace Modules/Core/Wrappers/SWIG/src/python/CMakeLists.txt \
> +        --replace-fail ''\'''${ITK_INCLUDE_DIRS}' "${otb-itk}/include/ITK-${itkMajorMinorVersion}"
> +    ''
> +    # Add the header file "vcl_legacy_aliases.h", which defines the legacy vcl_* functions.
> +    # This patch fixes the unreproducible build of OTB on the Btrfs filesystem.

It occurs on ext4 as well - which was my case. 

```suggestion
    # This patch fixes the unreproducible build of OTB.
```
