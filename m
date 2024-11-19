From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymupdf: bundle `mupdf` package
Date: Tue, 19 Nov 2024 07:28:43 +0000
Message-ID: <352845.rc1847776070@nixpkgs.nixlore.dev>
In-Reply-To: <352845.patch.97bf62da4d0c@nixpkgs.nixlore.dev>
References: <352845@nixpkgs.nixlore.dev> <352845.patch.97bf62da4d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352845#discussion_r1847776070
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -89,12 +87,17 @@ buildPythonPackage rec {
> [...]
> +      # manually add mupdf rpath until upstream fixes it
> +      for lib in */*.so $out/${python.sitePackages}/*/*.so; do
> +        install_name_tool -add_rpath ${lib.getLib mupdf-cxx}/lib "$lib"
> +      done
> +    '')
> +    + ''
> +      # bundle the `mupdf` module provided by mupdf-cxx
> +      cp -r ${lib.getLib mupdf-cxx}/${python.sitePackages}/mupdf $out/${python.sitePackages}/mupdf

Could also use `ln -s` to save space.
