From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Wed, 19 Jun 2024 19:24:52 +0000
Message-ID: <311198.rc1646621686@nixpkgs.nixlore.dev>
In-Reply-To: <311198.rc1645182464@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.rc1645182464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1646621686
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -36,6 +36,17 @@ buildPythonPackage rec {
>      export BERKELEYDB_DIR=${pkgs.db.dev};
>    '';
>  
> +  postPatch = ''
> +    substituteInPlace test3.py \
> +      --replace-fail "from distutils.util import get_platform" "import platform" \
> +      --replace-fail "get_platform()" "f'{platform.system().lower()}-{platform.machine()}'" \

Thanks a lot for your investigation of the root problem and this proposed fix.
I've added your fix and removed the other one that is broken.
