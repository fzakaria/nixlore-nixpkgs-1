From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.skein: unbreak by patching distutils,
Date: Thu, 09 May 2024 05:20:06 +0000
Message-ID: <310218.c2101957491@nixpkgs.nixlore.dev>
In-Reply-To: <310218@nixpkgs.nixlore.dev>
References: <310218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310218#issuecomment-2101957491
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-310218]$ nix-shell -I nixpkgs=$PWD/nixpkgs -p 'pkgs.python3.withPackages (p: with p; [ skein ])'
this derivation will be built:
  /nix/store/xav2y68ays9p0hqlsx1xximdl0hgiqqg-python3-3.11.9-env.drv
building '/nix/store/xav2y68ays9p0hqlsx1xximdl0hgiqqg-python3-3.11.9-env.drv'...
created 258 symlinks in user environment

[nix-shell:~/.cache/nixpkgs-review/pr-310218]$ python
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import skein
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/4ix14p6233al1d94gs55bvc1c48d0cqi-python3.12-skein-0.8.2/lib/python3.12/site-packages/skein/__init__.py", line 1, in <module>
    from . import kv
  File "/nix/store/4ix14p6233al1d94gs55bvc1c48d0cqi-python3.12-skein-0.8.2/lib/python3.12/site-packages/skein/kv.py", line 12, in <module>
    import grpc as _grpc
  File "/nix/store/2qkc40wsir4qrynfwfmqlbssbcvaincq-python3.12-grpcio-1.62.2/lib/python3.12/site-packages/grpc/__init__.py", line 22, in <module>
    from grpc import _compression
  File "/nix/store/2qkc40wsir4qrynfwfmqlbssbcvaincq-python3.12-grpcio-1.62.2/lib/python3.12/site-packages/grpc/_compression.py", line 20, in <module>
    from grpc._cython import cygrpc
ImportError: cannot import name 'cygrpc' from 'grpc._cython' (/nix/store/2qkc40wsir4qrynfwfmqlbssbcvaincq-python3.12-grpcio-1.62.2/lib/python3.12/site-packages/grpc/_cython/__init__.py)
>>>

[nix-shell:~/.cache/nixpkgs-review/pr-310218]$
exit

[nix-shell:~/.cache/nixpkgs-review/pr-310218]$ nix-shell -I nixpkgs=$PWD/nixpkgs -p 'pkgs.python312.withPackages (p: with p; [ skein ])'

[nix-shell:~/.cache/nixpkgs-review/pr-310218]$ python
Python 3.12.3 (main, Apr  9 2024, 08:09:14) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import skein
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/4ix14p6233al1d94gs55bvc1c48d0cqi-python3.12-skein-0.8.2/lib/python3.12/site-packages/skein/__init__.py", line 1, in <module>
    from . import kv
  File "/nix/store/4ix14p6233al1d94gs55bvc1c48d0cqi-python3.12-skein-0.8.2/lib/python3.12/site-packages/skein/kv.py", line 17, in <module>
    from .model import (
  File "/nix/store/4ix14p6233al1d94gs55bvc1c48d0cqi-python3.12-skein-0.8.2/lib/python3.12/site-packages/skein/model.py", line 13, in <module>
    from .objects import Enum, ProtobufMessage, Specification, required
  File "/nix/store/4ix14p6233al1d94gs55bvc1c48d0cqi-python3.12-skein-0.8.2/lib/python3.12/site-packages/skein/objects.py", line 7, in <module>
    from .utils import format_list, ensure_unicode, datetime_to_millis
  File "/nix/store/4ix14p6233al1d94gs55bvc1c48d0cqi-python3.12-skein-0.8.2/lib/python3.12/site-packages/skein/utils.py", line 9, in <module>
    from setuptools._distutils.version import LooseVersion
ModuleNotFoundError: No module named 'setuptools'
```
Build succeeds, but fails to import. I'm not sure how it's passing the `pythonImportsCheck = [ "skein" ];`. Looking into it.

EDIT: ignore the python 3.11 failure, it was picking up the wrong skein from pythonpath in the nixpkgs-review env.
