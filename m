From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 03:45:03 +0000
Message-ID: <343376.rc1769464641@nixpkgs.nixlore.dev>
In-Reply-To: <343376.rc1769461953@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev> <343376.rc1769461953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#discussion_r1769464641
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1054,6 +1054,7 @@ mapAliases ({
>  
>    ### N ###
>  
> +  nbqa = lib.warn "nbqa has been moved to python3Packages.nbqa" python3Packages.nbqa; # Added 2024-09-20

> Having it available both as pkgs.nbqa and pkgs.python3Packages.nbqa has value - some users just want to use the CLI, and others actually want to interact with it via Python.

You can use the CLI of packages built with `buildPythonPackage`. It's just that the application won't be in the top-level namespace.
```
nixpkgs on  move-nbqa-to-python3packages [$] took 17s 
❯ nix build .#python3Packages.nbqa

nixpkgs on  move-nbqa-to-python3packages [$] took 5s 
❯ result/bin/nbqa 
usage: nbqa <code quality tool> <notebook or directory> <nbqa options> <code quality tool arguments>

Please specify:
- 1) a code quality tool (e.g. `black`, `pyupgrade`, `flake`, ...)
- 2) some notebooks (or, if supported by the tool, directories)
- 3) (optional) flags for nbqa (e.g. `--nbqa-diff`, `--nbqa-shell`)
- 4) (optional) flags for code quality tool (e.g. `--line-length` for `black`)

Examples:
    nbqa flake8 notebook.ipynb
    nbqa black notebook.ipynb --line-length=96
    nbqa pyupgrade notebook_1.ipynb notebook_2.ipynb

See https://nbqa.readthedocs.io/en/latest/index.html for more details on how to run `nbqa`.
nbqa: error: the following arguments are required: command, root_dirs

nixpkgs on  move-nbqa-to-python3packages [$] 
❯ nix run .#python3Packages.nbqa
usage: nbqa <code quality tool> <notebook or directory> <nbqa options> <code quality tool arguments>

Please specify:
- 1) a code quality tool (e.g. `black`, `pyupgrade`, `flake`, ...)
- 2) some notebooks (or, if supported by the tool, directories)
- 3) (optional) flags for nbqa (e.g. `--nbqa-diff`, `--nbqa-shell`)
- 4) (optional) flags for code quality tool (e.g. `--line-length` for `black`)

Examples:
    nbqa flake8 notebook.ipynb
    nbqa black notebook.ipynb --line-length=96
    nbqa pyupgrade notebook_1.ipynb notebook_2.ipynb

See https://nbqa.readthedocs.io/en/latest/index.html for more details on how to run `nbqa`.
nbqa: error: the following arguments are required: command, root_dirs

```
See the guidelines in the first and second paragraph of https://nixos.org/manual/nixpkgs/stable/#building-packages-and-applications

> Python libraries and applications that use setuptools or distutils are typically built with respectively the [buildPythonPackage](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function) and [buildPythonApplication](https://nixos.org/manual/nixpkgs/stable/#buildpythonapplication-function) functions. These two functions also support installing a wheel.
>
> All Python packages reside in `pkgs/top-level/python-packages.nix` and all applications elsewhere. **In case a package is used as both a library and an application, then the package should be in `pkgs/top-level/python-packages.nix`** since only those packages are made available for all interpreter versions. The preferred location for library expressions is in `pkgs/development/python-modules`. It is important that these packages are called from `pkgs/top-level/python-packages.nix` and not elsewhere, to guarantee the right version of the package is built.

(Emphasis added)
