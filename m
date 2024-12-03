From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 03 Dec 2024 13:24:35 +0000
Message-ID: <320783.rc1867717662@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1662883053@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1662883053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1867717662
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  As of this writing, ${grammarDrv.pname} surprisingly doesn't have a license.
> +  This trap is set here to guarantee that if it ever does have a license, this package will inherit the license.
> +'');
> +buildPythonPackage {
> +  inherit version;
> +  pname = drvPrefix;
> +
> +  src = symlinkJoin {

Hi, that is indeed a solution. However, note that two files are generated from the variable: ${snakeCaseName}/__init__.py and ${snakeCaseName}/binding.c.

This may require some file movement. Perhaps a hybrid solution could work as well.
