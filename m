From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flet: fix flet by nix run complaining about missing flet
Date: Thu, 27 Jun 2024 21:26:18 +0000
Message-ID: <320913.rc1657834314@nixpkgs.nixlore.dev>
In-Reply-To: <320913.patch.161f6b04e3fc@nixpkgs.nixlore.dev>
References: <320913@nixpkgs.nixlore.dev> <320913.patch.161f6b04e3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320913#discussion_r1657834314
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
> @@ -62,6 +63,11 @@ buildPythonPackage rec {
>  
>    doCheck = false;
>  
> +  fixupPhase = ''
> +    wrapProgram $out/bin/flet \
> +      --prefix PYTHONPATH : $PYTHONPATH
> +  '';

```suggestion
makeWrapperArgs = [
  "--prefix PYTHONPATH : $PYTHONPATH"
];
```

However, I can't reproduce the import error because `bin/.flet-wrapped` already contains a line like this

```python
import sys;import site;import functools;sys.argv[0] = '/nix/store/6ynbyvrzxy5g7maa7w8xm5mhxz23kmvv-python3.11-flet-0.22.1/bin/flet';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/6ynbyvrzxy5g7maa7w8xm5mhxz23kmvv-python3.11-flet-0.22.1/lib/python3.11/site-packages','/nix/store/4akqnwj2agnmf7jpr2w782d76yaalzfs-python3.11-fastapi-0.110.2/lib/python3...
```

```
$ ./result/bin/flet
usage: flet [-h] [--version] {create,run,pack,publish,build} ...

positional arguments:
  {create,run,pack,publish,build}
    create              Create a new Flet app from a template.
    run                 Run Flet app.
    pack                Package Flet app to a standalone bundle.
    publish             Publish Flet app as a standalone web app.
    build               Build an executable app or install bundle.

options:
  -h, --help            show this help message and exit
  --version             show program's version number and exit
```
