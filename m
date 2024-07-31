From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 19:02:15 +0000
Message-ID: <330747.c2261208403@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261208403
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have build successfully off master. However, `nix build` doesn't actually try to import anything, so the problem never shows up. If we instead create the file `shell.nix`
```nix
# this nixpkgs repo is checked out to master, pulled just now
with import "/home/romeo/Documents/github/nixpkgs" {};

pkgs.mkShell {
  buildInputs = [
    (python311.withPackages (ps: [
      ps.python
      ps.mlflow
      # Add other packages here if needed
    ]))
  ];
}
```
and run
```
nix-shell --run "python -c 'import mlflow'"
```
the same problem occurs again.

 See here
```
$ nix-shell --run "python -c 'import mlflow'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/cnwbc3frr5sxl9gfs05i6il00hci6xl6-python3-3.11.9-env/lib/python3.11/site-packages/mlflow/__init__.py", line 34, in <module>
    from mlflow import (
  File "/nix/store/cnwbc3frr5sxl9gfs05i6il00hci6xl6-python3-3.11.9-env/lib/python3.11/site-packages/mlflow/models/__init__.py", line 44, in <module>
    from mlflow.models.model import Model, get_model_info, set_model
  File "/nix/store/cnwbc3frr5sxl9gfs05i6il00hci6xl6-python3-3.11.9-env/lib/python3.11/site-packages/mlflow/models/model.py", line 28, in <module>
    from mlflow.utils.environment import (
  File "/nix/store/cnwbc3frr5sxl9gfs05i6il00hci6xl6-python3-3.11.9-env/lib/python3.11/site-packages/mlflow/utils/environment.py", line 24, in <module>
    from mlflow.utils.requirements_utils import (
  File "/nix/store/cnwbc3frr5sxl9gfs05i6il00hci6xl6-python3-3.11.9-env/lib/python3.11/site-packages/mlflow/utils/requirements_utils.py", line 20, in <module>
    import pkg_resources  # noqa: TID251
    ^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'pkg_resources'
```
So basically, it seems building `mlflow` doesn't actually try to import, and so the problem never shows up. In your screenshot, you also just build.

(Btw, I don't think there's an easy way to do something like `nix shell .#python311Packages.mlflow .#python311Packages.python`, right? When I run that, `python` is actually not aware of `mlflow`.

EDIT: [Seem like it](https://discourse.nixos.org/t/using-nix-run-with-several-packages/25177/3).)
