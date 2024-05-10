From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Fri, 10 May 2024 08:34:36 +0000
Message-ID: <308157.rc1596456362@nixpkgs.nixlore.dev>
In-Reply-To: <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1596456362
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -29,10 +24,18 @@ buildPythonPackage rec {
>      export BERKELEYDB_DIR=${pkgs.db.dev};
>    '';
>  
> +  postPatch = ''
> +    substituteInPlace test3.py \
> +      --replace-warn "from distutils.util import get_platform" "import platform" \
> +      --replace-warn "get_platform()" "f'{platform.system().lower()}-{platform.machine()}'" \
> +      --replace-warn "_TextTestResult" "TextTestResult"

At first glance I would say that we should fail (`--replace-fail`) here.
