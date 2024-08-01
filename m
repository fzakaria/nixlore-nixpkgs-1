From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Thu, 01 Aug 2024 08:04:33 +0000
Message-ID: <327976.rc1699620250@nixpkgs.nixlore.dev>
In-Reply-To: <327976.patch.b65dfc316107@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev> <327976.patch.b65dfc316107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1699620250
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
> @@ -7,28 +7,37 @@
> [...]
> +      build_scripts/*.py \
> +      sources/shiboken2/CMakeLists.txt \
> +      sources/pyside2/CMakeLists.txt \
> +      sources/shiboken2/data/shiboken_helpers.cmake \
> +      sources/pyside2-tools/CMakeLists.txt \
> +      sources/shiboken2/tests/samplebinding/numpy_test.py \
> +      --replace "from distutils" "import setuptools; from distutils" \
> +      --replace "import distutils" "import setuptools; import distutils"

```suggestion
      --replace-fail "from distutils" "import setuptools; from distutils" \
      --replace-fail "import distutils" "import setuptools; import distutils"
```
