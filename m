From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 18:09:30 +0000
Message-ID: <330747.c2261105493@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261105493
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can it be that it works upstream? I do see that the last line reads `Check whether the following modules can be imported: mlflow`. However, for me it doesn't work (without my proposed modifications).
```
nix-shell -p python311Packages.mlflow --run "python -c 'import mlflow'"

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/3zkbxgfqx54pys6d6klfqrgxxkf18qys-python3.11-mlflow-2.10.2/lib/python3.11/site-packages/mlflow/__init__.py", line 44, in <module>
    from mlflow import (
  File "/nix/store/3zkbxgfqx54pys6d6klfqrgxxkf18qys-python3.11-mlflow-2.10.2/lib/python3.11/site-packages/mlflow/models/__init__.py", line 45, in <module>
    from mlflow.utils.environment import infer_pip_requirements
  File "/nix/store/3zkbxgfqx54pys6d6klfqrgxxkf18qys-python3.11-mlflow-2.10.2/lib/python3.11/site-packages/mlflow/utils/environment.py", line 17, in <module>
    from mlflow.utils.requirements_utils import (
  File "/nix/store/3zkbxgfqx54pys6d6klfqrgxxkf18qys-python3.11-mlflow-2.10.2/lib/python3.11/site-packages/mlflow/utils/requirements_utils.py", line 20, in <module>
    import pkg_resources  # noqa: TID251
    ^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'pkg_resources'
```
This happens to me both on my work machine, and on a clean remote nixos install.
