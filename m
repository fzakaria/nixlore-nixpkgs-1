From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.pyopencl: try to enable tests
Date: Wed, 28 Aug 2024 14:02:04 +0000
Message-ID: <337923.rc1734746513@nixpkgs.nixlore.dev>
In-Reply-To: <337923.rc1734680046@nixpkgs.nixlore.dev>
References: <337923@nixpkgs.nixlore.dev> <337923.rc1734680046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337923#discussion_r1734746513
X-GitHub-Login: GaetanLepage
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

Yes maybe.
Here is what I have for a normal installation of this package with `pip`:

```
galepage@auriga:~/.local$ ls -l lib/python3.10/site-packages/pyopencl
total 1276
-rw-r--r-- 1 galepage robotlearn  51265 Aug 28 15:59 algorithm.py
-rw-r--r-- 1 galepage robotlearn 111717 Aug 28 15:59 array.py
-rw-r--r-- 1 galepage robotlearn   7960 Aug 28 15:59 bitonic_sort.py
-rw-r--r-- 1 galepage robotlearn  16172 Aug 28 15:59 bitonic_sort_templates.py
-rw-r--r-- 1 galepage robotlearn  15959 Aug 28 15:59 cache.py
-rw-r--r-- 1 galepage robotlearn   5661 Aug 28 15:59 capture_call.py
drwxr-xr-x 3 galepage robotlearn   4096 Aug 28 15:59 characterize
drwxr-xr-x 3 galepage robotlearn   4096 Aug 28 15:59 cl
-rwxr-xr-x 1 galepage robotlearn 734945 Aug 28 15:59 _cl.cpython-310-x86_64-linux-gnu.so
-rw-r--r-- 1 galepage robotlearn   8222 Aug 28 15:59 clmath.py
-rw-r--r-- 1 galepage robotlearn  13043 Aug 28 15:59 clrandom.py
-rw-r--r-- 1 galepage robotlearn   4818 Aug 28 15:59 cltypes.py
-rw-r--r-- 1 galepage robotlearn   2074 Aug 28 15:59 _cluda.py
drwxr-xr-x 4 galepage robotlearn   4096 Aug 28 15:59 compyte
-rw-r--r-- 1 galepage robotlearn  38602 Aug 28 15:59 elementwise.py
-rw-r--r-- 1 galepage robotlearn  81108 Aug 28 15:59 __init__.py
-rw-r--r-- 1 galepage robotlearn  14023 Aug 28 15:59 invoker.py
-rw-r--r-- 1 galepage robotlearn   1914 Aug 28 15:59 ipython_ext.py
-rw-r--r-- 1 galepage robotlearn    610 Aug 28 15:59 _mymako.py
drwxr-xr-x 2 galepage robotlearn   4096 Aug 28 15:59 __pycache__
-rw-r--r-- 1 galepage robotlearn  25524 Aug 28 15:59 reduction.py
-rw-r--r-- 1 galepage robotlearn  65529 Aug 28 15:59 scan.py
-rw-r--r-- 1 galepage robotlearn  45993 Aug 28 15:59 tools.py
-rw-r--r-- 1 galepage robotlearn    267 Aug 28 15:59 version.py
```
