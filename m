From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: modernize python packages
Date: Mon, 12 Aug 2024 13:42:27 +0000
Message-ID: <334019.rc1713808542@nixpkgs.nixlore.dev>
In-Reply-To: <334019.patch.12ebc22f045c@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev> <334019.patch.12ebc22f045c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019#discussion_r1713808542
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pglast/default.nix b/pkgs/development/python-modules/pglast/default.nix
> @@ -19,11 +19,13 @@ buildPythonPackage rec {
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ setuptools ];
>  
>    postPatch = ''
>      substituteInPlace setup.cfg \
> -      --replace "--cov=pglast --cov-report term-missing" ""
> +      --replace-fail "--cov=pglast --cov-report term-missing" ""

why not `pytest-cov-stub` instead? (it appears to work when I tried)
