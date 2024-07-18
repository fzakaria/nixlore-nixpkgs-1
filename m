From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Thu, 18 Jul 2024 17:06:19 +0000
Message-ID: <327321.rc1683212342@nixpkgs.nixlore.dev>
In-Reply-To: <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1683212342
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -25,109 +101,62 @@ stdenv.mkDerivation rec {
> [...]
> -    # Remove tiff, jpg and png to be sure the nixpkgs-provided ones are used
> -    rm -rf tiff jpg png
> -
> -    export AR="$AR rusc"
> +      cat "$extraJamtopPath" >> Jamtop
> +  '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    substituteInPlace Jambase \
> +      --replace "-m64" ""

_v.s._
```suggestion
    substituteInPlace Jambase --replace-fail "-m64" ""
```
