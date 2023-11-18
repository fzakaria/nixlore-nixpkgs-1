From: "prokorpio" <prokorpio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05] Build failure: python3.10-jupyter-server
Date: Sat, 18 Nov 2023 07:40:05 +0000
Message-ID: <267916.c1817426406@nixpkgs.nixlore.dev>
In-Reply-To: <267916@nixpkgs.nixlore.dev>
References: <267916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267916#issuecomment-1817426406
X-GitHub-Login: prokorpio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who are using `python3.withPackages` and need a workaround without using flakes, I found an alternative approach to create a python dev environment without relying much on `nixpkgs`, and simply use `pip` like in other distro's.

You can setup a `shell.nix` like this:
```Nix
{ pkgs ? import <nixpkgs> { } }:

let
  pythonEnv = pkgs.python3.withPackages(ps: [
    ps.pip
    ps.wheel
    ps.setuptools
  ]);

in
pkgs.mkShell {
  shellHook = ''
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [
      pkgs.stdenv.cc.cc
    ]}
  '';
  packages = [
    pythonEnv
  ];
}
```
You can then activate the nix shell to get python, then create and activate a python virtual environment via:
``` bash
nix-shell shell.nix
python -m venv venv
source venv/bin/activate
```
Finally, you can proceed to use pip as you would in other distro's. For example:
```bash
pip install jupyterlab
```
Additionally, you may use `direnv` so you can automatically enter the virtual environment when you `cd` into your dev directory. Simply create a `.envrc` with the following contents:
```bash
use_nix
source venv/bin/activate
```
Note that this is probably not very idiomatic from Nix perspective, although perhaps more stable.

### Some references
1. [Nixpkg manual on python development](https://nixos.org/manual/nixpkgs/stable/#how-to-consume-python-modules-using-pip-in-a-virtual-environment-like-i-am-used-to-on-other-operating-systems)
2. [LD_LIBRARY_PATH shellHook](https://discourse.nixos.org/t/nixos-with-poetry-installed-pandas-libstdc-so-6-cannot-open-shared-object-file/8442/9)
