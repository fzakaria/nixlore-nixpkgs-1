From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Fix venv creation in Python environments
Date: Wed, 20 Dec 2023 18:34:40 +0000
Message-ID: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The problem

The way we build python environments is subtly broken. A python environment should be semantically
identical to a vanilla Python installation in, say, `/usr/local`. The current implementation,
however, differs in two important ways.

The first is that it's impossible to use python packages from the environment in python virtual
environments. Here's a demonstration:
```shell
# build using nixpkgs master branch
> nix-build \
  -E '{pkgs ? import <nixpkgs> {}}: pkgs.python3.withPackages (ps: [ps.requests])' \
  -o classic
/nix/store/g8r3c4fwrl5gzz2qybj3i7s5119q8qs2-python3-3.10.12-env

# we can import a package installed in the environment
> classic/bin/python -c 'import requests; print(requests)'
<module 'requests' from '/nix/store/g8r3c4fwrl5gzz2qybj3i7s5119q8qs2-python3-3.10.12-env/lib/python3.10/site-packages/requests/__init__.py'>

# but can't import that package from a venv
> classic/bin/python -m venv --system-site-packages classic-venv
> classic-venv/bin/python -c 'import requests; print(requests)'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'requests'
```
Another problem is that the nix installation of python appears to python code to be a virtual
environment. The canonical way to detect a Python venv is to compare `sys.prefix` to
`sys.base_prefix`. In the base python installation, they will have the same value, but a venv will
update `sys.prefix` to point to the venv.
```shell
# the nix environment appears to be a venv
> classic/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/nix/store/2rrfpkq6cr8ppip9szl0z1qfdlskdinq-python3-3.10.12
/nix/store/g8r3c4fwrl5gzz2qybj3i7s5119q8qs2-python3-3.10.12-env

# the venv has sys.base_prefix set to the bare python interpreter package
> classic-venv/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/nix/store/2rrfpkq6cr8ppip9szl0z1qfdlskdinq-python3-3.10.12
/Users/cwp/dev/nixpkgs/classic-venv
```
The nix-generated environment *appears* to be a venv, but it's not. Most notably, it lacks a
`pyvenv.cfg` file in the root directory, but the structure of the file tree and the symlinks it
contains are also a bit different. Sophisticated python code that manipulates virtualenvs fails when
run in a nix environment.

## The cause

The build machinery for Python packages does some clever manipulation of the Python runtime to make
the python interpreter and python packages that are individually defined as nix derivations
available to python code without copying them all into a single directory the way a vanilla Python
installation does.

The python interpreter packages use the [sitecustomize](https://docs.python.org/3/library/site.html#module-sitecustomize)
hook to read environment variables and manipulate the python runtime:
  - it sets `sys.executable` based on `NIX_PYTHONEXECUTABLE`
  - it sets `sys.prefix` based on `NIX_PYTHONPREFIX`
  - it adds directories to `sys.path` based on `NIX_PYTHONPATH`

When a python environment with additional packages is built, a wrapper is [created](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrapper.nix#L45)
that invokes the python interpreter with the correct environment supply the sitecustomize module
with the information it needs. This wrapper is what causes the issues mentioned above. The python
interpeter relies *very heavily* on the path with which it is invoked to initialize its runtime. The
wrapper is quite transparent; it invokes the python interpreter with the "real" path of the
interpreter rather than that of the wrapper. This leads the python runtime to get built in the
context of the bare interpreter, rather than the full environment. The sitecustomize module then
makes some tweaks, but it can't completely compensate for the "incorrect" initialization of the
runtime.

## The solution

The fix is pretty simple. Rather than invoking python with the "correct" path to the interpreter,
we invoke it with the path to the *wrapper*. This causes python to initialize its runtime correctly,
and makes all the sitecustomize machinery unnecessary. Rather than manipulating the
python runtime, we rely on symlinks to make the various nix packages available in the enviornment.
```shell
# build using a patched nixpkgs
> nix-build \
  -I nixpkgs="$HOME/dev/nixpkgs" \
  -E '{pkgs ? import <nixpkgs> {}}: pkgs.python3.withPackages (ps: [ps.requests])' \
  -o fixed
/nix/store/bm1s987flajl504nk3k7bkidx4zf1pj0-python3-3.10.12-env

# we can import packages from the nix environment and the venv
> /nix/store/bm1s987flajl504nk3k7bkidx4zf1pj0-python3-3.10.12-env/bin/python -m venv --system-site-packages fixed-venv
> fixed-venv/bin/pip install six
Collecting six
  Using cached six-1.16.0-py2.py3-none-any.whl (11 kB)
Installing collected packages: six
Successfully installed six-1.16.0
> fixed-venv/bin/python -c 'import six; import requests; print(six); print(requests)'
<module 'six' from '/Users/cwp/dev/eg-nix-venv/fixed-venv/lib/python3.10/site-packages/six.py'>
<module 'requests' from '/nix/store/bm1s987flajl504nk3k7bkidx4zf1pj0-python3-3.10.12-env/lib/python3.10/site-packages/requests/__init__.py'>

# sys.prefix matches sys.base_prefix, so it doesn't look like a venv
> /nix/store/bm1s987flajl504nk3k7bkidx4zf1pj0-python3-3.10.12-env/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/nix/store/bm1s987flajl504nk3k7bkidx4zf1pj0-python3-3.10.12-env
/nix/store/bm1s987flajl504nk3k7bkidx4zf1pj0-python3-3.10.12-env

# this also works when python is invoked through a symlink
> fixed/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/Users/cwp/dev/eg-nix-venv/fixed
/Users/cwp/dev/eg-nix-venv/fixed

# the venv has sys.base_prefix set to the environment
> fixed-venv/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/nix/store/bm1s987flajl504nk3k7bkidx4zf1pj0-python3-3.10.12-env
/Users/cwp/dev/eg-nix-venv/fixed-venv
```
This approach has several benefits:
- virtualenvs can use packages from the python environment
- the nix environment no longer looks like a virtualenv to Python code
- simplifies the Python interpreter packages
- makes it possible to write nix packages that use `sitecustomize` for their own purposes

## Testing

This change obviously affects a great many packages, some of which may depend on the current
behavior. I haven't done much testing, because:
- it requires a large graph of packages to be compiled from scratch, even when applied to an older commit of nixpkgs
- automated tests seem to fail with errors unrelated to the change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275701
base-commit: 5a2110cb61a9a9b743d5a5e5c5d1cfbd2e6cbb8d
