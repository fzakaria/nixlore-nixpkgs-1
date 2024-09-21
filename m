From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 20:01:56 +0000
Message-ID: <343376.c2365304355@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2365304355
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it is necessary to use a specific version of optimized python to run linter or formatter

My main motivation for this is to reduce the number of python versions in my closure. And I already have a single python environment for all of my scientific python packages.

> `pkgs.nbqa.override { withIsort = true; withBlack = true; withExtraModules = [ your-module ]; }`

AFAIK, `nbqa` doesn't currently have any such `with*` options.

> Otherwise, you can use toPythonModule function.

Hmmm... `toPythonModule` seems like it should do exactly what I want, but I am observing some weird results with it. For example, I did

```nix
  myPythonEnv = pkgs.python311.withPackages (pyPkgs: [
    pyPkgs.isort
    pyPkgs.black
    # ... lots of other packages
    (pyPkgs.toPythonModule pkgs.nbqa)
  ]);
```

and while the `nbqa` binary seems to work (and even pick up other dependencies installed in the environment), I am not sure if it actually does what I expected. For example:

```sh
which nbqa
# /run/current-system/sw/bin/nbqa

realpath /run/current-system/sw/bin/nbqa
# /nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/bin/nbqa

grep --text "set 'NIX_" /nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/bin/nbqa
#     --set 'NIX_PYTHONPREFIX' '/nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env' \
#     --set 'NIX_PYTHONEXECUTABLE' '/nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/bin/python3.11' \
#     --set 'NIX_PYTHONPATH' '/nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/lib/python3.11/site-packages' \

ls -go /nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/lib
# lrwxrwxrwx 1  79 Jan  1  1970 libpython3.11.so -> /nix/store/zy22nlap6gznpjhqry4w0hgw5mf62q3f-python3-3.11.9/lib/libpython3.11.so
# lrwxrwxrwx 1  83 Jan  1  1970 libpython3.11.so.1.0 -> /nix/store/zy22nlap6gznpjhqry4w0hgw5mf62q3f-python3-3.11.9/lib/libpython3.11.so.1.0
# lrwxrwxrwx 1  76 Jan  1  1970 libpython3.so -> /nix/store/zy22nlap6gznpjhqry4w0hgw5mf62q3f-python3-3.11.9/lib/libpython3.so
# lrwxrwxrwx 1  72 Jan  1  1970 pkgconfig -> /nix/store/zy22nlap6gznpjhqry4w0hgw5mf62q3f-python3-3.11.9/lib/pkgconfig
# dr-xr-xr-x 3 209 Jan  1  1970 python3.11
# lrwxrwxrwx 1  69 Jan  1  1970 python3.12 -> /nix/store/5n3mhc4m9w72kgmds6cwmd9msgvv60bv-nbqa-1.9.0/lib/python3.12

ls -god /nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/lib/python*/site-packages/*nbqa*
# dr-xr-xr-x 4 17 Jan  1  1970 /nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/lib/python3.12/site-packages/nbqa
# dr-xr-xr-x 2  8 Jan  1  1970 /nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/lib/python3.12/site-packages/nbqa-1.9.0.dist-info

realpath /nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/lib/python*/site-packages/*nbqa*
# /nix/store/5n3mhc4m9w72kgmds6cwmd9msgvv60bv-nbqa-1.9.0/lib/python3.12/site-packages/nbqa
# /nix/store/5n3mhc4m9w72kgmds6cwmd9msgvv60bv-nbqa-1.9.0/lib/python3.12/site-packages/nbqa-1.9.0.dist-info
```

So it seems that since `pkgs.python3` was `python312` and `nbqa` was originally built with `python3`, some references to `python3.12` still remain. I am honestly not 100% sure, how does the `nbqa` binary even work in this case:

```sh
nbqa --version
# nbqa 1.9.0

export NIX_PYTHONPREFIX=/nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env
export PYTHONPREFIX=/nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env
export NIX_PYTHONPATH=/nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/lib/python3.11/site-packages
export PYTHONPATH=/nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/lib/python3.11/site-packages
/nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/bin/python3.11 -m nbqa --version

# /nix/store/xi4n8yv6r2dijchdv1g931r8nhj14r18-python3-3.11.9-env/bin/python3.11: No module named nbqa
```
