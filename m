From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Fri, 19 Jul 2024 08:19:55 +0000
Message-ID: <327321.rc1684019715@nixpkgs.nixlore.dev>
In-Reply-To: <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1684019715
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -25,109 +101,61 @@ stdenv.mkDerivation rec {
> [...]
> -  in ''
> -    cp ${jamTop} Jamtop
> -    substituteInPlace Makefile --replace "-j 3" "-j $NIX_BUILD_CORES"
> -    # Remove tiff, jpg and png to be sure the nixpkgs-provided ones are used
> -    rm -rf tiff jpg png
> -
> -    export AR="$AR rusc"
> +      cat "$extraJamtopPath" >> Jamtop

❓ I might be missing something, where is `extraJamtopPath` defined?
