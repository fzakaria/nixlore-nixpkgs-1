From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 25 May 2024 17:41:07 +0000
Message-ID: <311198.rc1614789603@nixpkgs.nixlore.dev>
In-Reply-To: <311198.patch.10e9deb7982f@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.patch.10e9deb7982f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1614789603
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -21,8 +21,16 @@ buildPythonPackage rec {
>    build-system = [ setuptools ];
>  
>    buildInputs = [ pkgs.db ];
> -
> -  doCheck = pythonOlder "3.12"; # distutils usage
> +  # See : https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1599257522
> +  # More details here : https://www.jcea.es/programacion/pybsddb.htm
> +  broken = pythonAtLeast "3.9" || pythonOlder "3.5";

`pythonOlder "3.5"` should be removed, since the link you provided specifically says that only this package of the two can support python <= 3.5
