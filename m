From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Thu, 01 Feb 2024 12:49:28 +0000
Message-ID: <275701.c1921256454@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1921256454
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is very exciting.
>
> Trying it out, I noticed some odd behavior on Darwin (which seems similar to the `mypy` issue described above, to my uneducated eyes). If I define a shell containing a Python environment, the prefixes differ depending on whether I invoke Python by the full path, or just as `python`. However, I have not been able to reproduce this under Linux.
>
> With the following `flake.nix`:
>
> ```nix
> {
>   description = "ulan";
> 
>   inputs = {
>     nixpkgs-python.url = "github:cwp/nixpkgs/python-env-venv";
>     utils.url = "github:numtide/flake-utils";
>   };
> 
>   outputs = { self, nixpkgs-python, utils, ... }:
>     utils.lib.eachDefaultSystem (system:
>       let
>         pkgs = nixpkgs-python.legacyPackages.${system};
>       in {
>         devShell = pkgs.mkShell {
>           packages = [
>             (pkgs.python39.withPackages (p: with p; [ virtualenv ]))
>           ];
>         };
>       });
> }
> ```
>
> I observe the following:
>
> ```shell
> $ nix develop
> $ which python
> /nix/store/fxn7kqrq8kfr6hbgjd83a5nyqvs35xpm-python3-3.9.17-env/bin/python
> $ python -c "import sys; print(sys.prefix, sys.base_prefix)"
> /nix/store/qqj0lswpsygrbgrhlc1jg4455gx3kq47-python3-3.9.17 /nix/store/qqj0lswpsygrbgrhlc1jg4455gx3kq47-python3-3.9.17
> $  $(which python) -c  "import sys; print(sys.prefix, sys.base_prefix)"
> /nix/store/fxn7kqrq8kfr6hbgjd83a5nyqvs35xpm-python3-3.9.17-env /nix/store/fxn7kqrq8kfr6hbgjd83a5nyqvs35xpm-python3-3.9.17-env
> $ python -c "import virtualenv"                                                                                                                                                      
> Traceback (most recent call last):
>   File "<string>", line 1, in <module>
> ModuleNotFoundError: No module named 'virtualenv'
> $ $(which python) -c "import virtualenv"
> <succeeds>
> ```
>
> The same applies with an activated `venv` in the mix:
>
> ```shell
> $ which python
> /Users/aobrien/src/underlying-analysis/.venv/bin/python
> $ python -c "import sys; print(sys.prefix, sys.base_prefix)"                                                                                                                  
> /nix/store/qqj0lswpsygrbgrhlc1jg4455gx3kq47-python3-3.9.17 /nix/store/qqj0lswpsygrbgrhlc1jg4455gx3kq47-python3-3.9.17
> $ .venv/bin/python -c "import sys; print(sys.prefix, sys.base_prefix)"                                                                                                        
> /Users/aobrien/src/underlying-analysis/.venv /nix/store/fxn7kqrq8kfr6hbgjd83a5nyqvs35xpm-python3-3.9.17-env
> ```
>
> Edit: Everything seems to become as-expected if I point `PYTHONHOME` at the Nix Python environment path.

If we have no test yet covering this case then we should have it.
