From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wfuzz: fix build on Python 3.12
Date: Tue, 30 Jul 2024 19:36:19 +0000
Message-ID: <329970.rc1697479334@nixpkgs.nixlore.dev>
In-Reply-To: <329970.patch.e2d06ea4f56b@nixpkgs.nixlore.dev>
References: <329970@nixpkgs.nixlore.dev> <329970.patch.e2d06ea4f56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329970#discussion_r1697479334
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
> @@ -29,9 +30,22 @@ buildPythonPackage rec {
> [...]
> +
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "pyparsing>=2.4*" "pyparsing>=2.4"
> +
> +    # fix distutils use for Python 3.12
> +    substituteInPlace src/wfuzz/plugin_api/base.py \
> +      --replace "from distutils import util" "from setuptools._distutils import util"

```suggestion
      --replace-fail "from distutils import util" "from setuptools._distutils import util"
```
