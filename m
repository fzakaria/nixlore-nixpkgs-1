From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.pyopencl: try to enable tests
Date: Wed, 28 Aug 2024 13:31:09 +0000
Message-ID: <337923.rc1734684410@nixpkgs.nixlore.dev>
In-Reply-To: <337923.rc1734680046@nixpkgs.nixlore.dev>
References: <337923@nixpkgs.nixlore.dev> <337923.rc1734680046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337923#discussion_r1734684410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -71,10 +71,11 @@ buildPythonPackage rec {
>      rm -rf pyopencl
>    '';
>  
> -  # gcc: error: pygpu_language_opencl.cpp: No such file or directory
> -  doCheck = false;
> -
> -  pythonImportsCheck = [ "pyopencl" ];
> +  pythonImportsCheck = [

That file doesn't exist 😅 Do we maybe need to install it?

```
 ➜ tree result/
 result
├──  lib
│   └──  python3.12
│       └──  site-packages
│           ├──  pyopencl
│           │   └──  _cl.cpython-312-x86_64-linux-gnu.so
│           └──  pyopencl-2024.2.7.dist-info
│               ├──  licenses
│               │   └──  LICENSE
│               ├──  METADATA
│               ├──  RECORD
│               └──  WHEEL
└──  nix-support
    └──  propagated-build-inputs
```
