From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Wed, 29 May 2024 19:11:07 +0000
Message-ID: <311198.rc1619360395@nixpkgs.nixlore.dev>
In-Reply-To: <311198.rc1616411243@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.rc1616411243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1619360395
X-GitHub-Login: AkechiShiro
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

Yes I believe it would be better to give a choice, only allowing broken package can be done by defining `NIXPKGS_ALLOW_BROKEN=1`
