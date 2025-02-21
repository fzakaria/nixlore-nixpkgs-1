From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mathutils: fix on python 3.13
Date: Fri, 21 Feb 2025 00:45:16 +0000
Message-ID: <383701.rc1964570008@nixpkgs.nixlore.dev>
In-Reply-To: <383701.rc1964074983@nixpkgs.nixlore.dev>
References: <383701@nixpkgs.nixlore.dev> <383701.rc1964074983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383701#discussion_r1964570008
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -2,16 +2,20 @@
> [...]
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "mathutils";
>    version = "3.3.0";
>    pyproject = true;
>  
> +  # error: implicit declaration of function ‘_PyLong_AsInt’; did you mean ‘PyLong_AsInt’? [-Wimplicit-function-declaration]

It appears that replacing `_PyLong_AsInt` with `PyLong_AsInt` is enough: https://github.com/python/cpython/issues/108444
