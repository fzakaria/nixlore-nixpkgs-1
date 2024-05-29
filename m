From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Wed, 29 May 2024 19:09:38 +0000
Message-ID: <311198.rc1619358832@nixpkgs.nixlore.dev>
In-Reply-To: <311198.rc1616413549@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.rc1616413549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1619358832
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -36,6 +34,17 @@ buildPythonPackage rec {
> [...]
>    '';
>  
> +  postPatch = ''
> +    substituteInPlace test3.py \
> +      --replace-fail "from distutils.util import get_platform" "import platform" \
> +      --replace-fail "get_platform()" "f'{platform.system().lower()}-{platform.machine()}'" \
> +      --replace-fail "_TextTestResult" "TextTestResult"
> +  '';

Shouldn't we leave this in case a new package is added in Nixpkgs that do depend on `bsddb3` but does not support `berkeleydb` and needs to built with Python 3.12 or above as it might become the default for the 24.05 release or the next stable release ? I don't see a reason, why it should be removed, right now, it doesn't break anything to leave it.
