From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sun, 02 Jun 2024 22:26:57 +0000
Message-ID: <311198.rc1623663114@nixpkgs.nixlore.dev>
In-Reply-To: <311198.rc1616411243@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.rc1616411243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1623663114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -21,12 +22,9 @@ buildPythonPackage rec {
> [...]
> -  doCheck = pythonOlder "3.12"; # distutils usage
> -
> -  checkPhase = ''
> -    ${python.interpreter} test.py
> -  '';
> +  # See : https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1599257522
> +  # More details here : https://www.jcea.es/programacion/pybsddb.htm
> +  broken = pythonAtLeast "3.10";

We use disabled for those cases where we know the package will not work.
