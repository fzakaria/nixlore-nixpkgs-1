From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: remove --replace in some non-trivial cases
Date: Fri, 04 Jul 2025 14:18:33 +0000
Message-ID: <422428.rc2185487030@nixpkgs.nixlore.dev>
In-Reply-To: <422428.patch.541930a8b5f5@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev> <422428.patch.541930a8b5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428#discussion_r2185487030
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snap7/default.nix b/pkgs/development/python-modules/python-snap7/default.nix
> @@ -21,13 +25,14 @@ buildPythonPackage rec {
> [...]
> -  '';
> -
>    build-system = [ setuptools ];
>  
> +  dependencies = [ click ];
> +
> +  postInstall = ''
> +    ln -s ${snap7}/lib $out/${python.sitePackages}/snap7/lib

The packages tries to load the bundled library from this location first.
(the PyPI wheel has a bundled .so in snap7/lib)

This is better, since we don't have to deal with .dylib and .so separately
