From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: fix "mupdf not found" import error
Date: Fri, 01 Nov 2024 11:47:48 +0000
Message-ID: <334596.c2451747275@nixpkgs.nixlore.dev>
In-Reply-To: <334596@nixpkgs.nixlore.dev>
References: <334596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334596#issuecomment-2451747275
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be tested using `nix-build -E 'with import ./. {}; python3.withPackages (ps: [ ps.pymupdf ])'` and then `./result/bin/python3 -c 'import pymupdf; print(pymupdf.__version__)'`.

Before the PR:
```
$ nix-build -E 'with import ./. {}; python3.withPackages (ps: [ ps.pymupdf ])'
/nix/store/37mb5xk23v4jrzy46acpval4wwhiiw91-python3-3.12.7-env
$ ./result/bin/python3 -c 'import pymupdf; print(pymupdf.__version__)'
Traceback (most recent call last):
  File "/nix/store/37mb5xk23v4jrzy46acpval4wwhiiw91-python3-3.12.7-env/lib/python3.12/site-packages/pymupdf/__init__.py", line 196, in <module>
    from . import mupdf
ImportError: cannot import name 'mupdf' from partially initialized module 'pymupdf' (most likely due to a circular import) (/nix/store/37mb5xk23v4jrzy46acpval4wwhiiw91-python3-3.12.7-env/lib/python3.12/site-packages/pymupdf/__init__.py)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/37mb5xk23v4jrzy46acpval4wwhiiw91-python3-3.12.7-env/lib/python3.12/site-packages/fitz/__init__.py", line 2, in <module>
    from pymupdf import *
  File "/nix/store/37mb5xk23v4jrzy46acpval4wwhiiw91-python3-3.12.7-env/lib/python3.12/site-packages/pymupdf/__init__.py", line 198, in <module>
    import mupdf
ModuleNotFoundError: No module named 'mupdf'
```
After the PR:
```
$ nix-build -E 'with import ./. {}; python3.withPackages (ps: [ ps.pymupdf ])'
/nix/store/k6xajrhjnyp9g6fglxxazqw62awm240j-python3-3.12.7-env
$ ./result/bin/python3 -c 'import pymupdf; print(pymupdf.__version__)'
1.24.10
```
This PR actually fixes the import error, since `withPackages` now picks up the Python module from mupdf-cxx, but I would still like to see another approach in the pymupdf module which just copies the `mupdf` module into the output of the `pymupdf` derivation. This also ensures compatibility with pyproject.nix / uv2nix (since that uses its own approach for dependency resolution) and would be more in line with how the upstream PyPI package works. See this PR for that solution: https://github.com/NixOS/nixpkgs/pull/352845

I've tested this on x86_64-linux, aarch64-linux and aarch64-darwin.

(If you want to test this on Darwin make sure to apply the related tesseract-codesigning-fix from here first: https://github.com/NixOS/nixpkgs/pull/352788)
