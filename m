From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Tue, 18 Jun 2024 22:42:36 +0000
Message-ID: <311198.rc1645186794@nixpkgs.nixlore.dev>
In-Reply-To: <311198.patch.10e9deb7982f@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.patch.10e9deb7982f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1645186794
X-GitHub-Login: TomaSajt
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
> +      --replace-fail "_TextTestResult" "TextTestResult"

I no longer think it's a good idea to try to support python >=3.10.
- upstream explicitly says that it's not supported by them
- the testing code doesn't work on later python versions
- we're using `disabled = pythonAtLeast "3.10";`, so it would always require overriding the package

So if we don't care about >=3.10, we can drop this line:
```suggestion
```
