From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.astropy-helpers: fix build for py312+; python3Packages.astroquery: fix build
Date: Tue, 26 Aug 2025 23:27:46 +0000
Message-ID: <424335.rc2302375767@nixpkgs.nixlore.dev>
In-Reply-To: <424335.patch.927ca2bba0bb@nixpkgs.nixlore.dev>
References: <424335@nixpkgs.nixlore.dev> <424335.patch.927ca2bba0bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424335#discussion_r2302375767
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy-helpers/default.nix b/pkgs/development/python-modules/astropy-helpers/default.nix
> @@ -12,15 +10,18 @@ buildPythonPackage rec {
> [...]
>      repo = "astropy-helpers";
>      tag = "v${version}";
>      hash = "sha256-MjL/I+ApyoyoD2NmKuKWpDbyuEgvBb2OBhxqj/w/3lk=";
>    };
>  
> +  patches = [
> +    # Fixes build with Python 3.12+
> +    ./python-imp.patch

would you be willing to submit this patch upstream and link to it?
