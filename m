From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Thu, 18 Jul 2024 17:05:47 +0000
Message-ID: <327321.rc1683211742@nixpkgs.nixlore.dev>
In-Reply-To: <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1683211742
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -25,109 +101,62 @@ stdenv.mkDerivation rec {
> [...]
> -      # enable USB instruments & support
> -      USE_USB = true ;
> -
> -      # enable dummy Demo Instrument (only if code is available)
> -      USE_DEMOINST = true ;
> +  postPatch = ''
> +      substituteInPlace Makefile --replace "-j 3" "-j $NIX_BUILD_CORES"
> +      substituteInPlace Jamtop --replace "EXIT Unable" "ECHO Unable"

Use of `--replace-fail` (or `--replace-warn` or `--replace-quiet) is preferred over `--replace`:
```suggestion
      substituteInPlace Makefile --replace-fail "-j 3" "-j $NIX_BUILD_CORES"
      substituteInPlace Jamtop --replace-fail "EXIT Unable" "ECHO Unable"
```
