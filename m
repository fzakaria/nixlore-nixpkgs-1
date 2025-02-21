From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mathutils: fix on python 3.13
Date: Fri, 21 Feb 2025 10:40:28 +0000
Message-ID: <383701.rc1965263650@nixpkgs.nixlore.dev>
In-Reply-To: <383701.patch.09db5cce97a0@nixpkgs.nixlore.dev>
References: <383701@nixpkgs.nixlore.dev> <383701.patch.09db5cce97a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383701#discussion_r1965263650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -19,16 +20,26 @@ buildPythonPackage rec {
> [...]
> +  # error: implicit declaration of function ‘_PyLong_AsInt’; did you mean ‘PyLong_AsInt’? [-Wimplicit-function-declaration]
> +  # https://github.com/python/cpython/issues/108444
> +  postPatch = lib.optionalString (pythonAtLeast "3.13") ''
> +    substituteInPlace src/generic/py_capi_utils.c \
> +      --replace-fail "_PyLong_AsInt" "PyLong_AsInt"
> +
> +    substituteInPlace src/generic/py_capi_utils.h \
> +      --replace-fail "_PyLong_AsInt" "PyLong_AsInt"

```suggestion
    substituteInPlace src/generic/py_capi_utils.{c,h} \
      --replace-fail "_PyLong_AsInt" "PyLong_AsInt"
```
does that work?
