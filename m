From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python `mlflow` package: missing propagated build input `setuptools`
Date: Sun, 28 Jul 2024 23:50:57 +0000
Message-ID: <330746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330746
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The python package `mlflow` is calling `import pkg_resources` internally and fails because `setuptools` are not available.
This crashes trying to load `mlflow` library or trying to launch the `mlflow-server` executable.

### Steps to reproduce
Try to import mlflow:
``` nix
nix-shell -p 'python3.withPackages (ps: with ps; [ mlflow ])' --run "python -c 'import mlflow'"
this derivation will be built:
  /nix/store/rsz95d827b8hj28jdh0c74vna1r29sss-python3-3.11.9-env.drv
  [...]
  File "/nix/store/7033g1fvcjdpz9s50pxaqcgss1bm3p7b-python3-3.11.9-env/lib/python3.11/site-packages/mlflow/utils/requirements_utils.py", line 20, in <module>
    import pkg_resources  # noqa: TID251
    ^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'pkg_resources'
```
but can be fixed by also loading the `setuptools` package.
``` sh
nix-shell -p 'python3.withPackages (ps: with ps; [ mlflow setuptools ])' --run "python -c 'import mlflow'"
# works


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

``` sh
[nix-shell:/nix/store]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.05 (Uakari), 24.05.20240727.8c50662`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/d6533m6b80n3c9lia5kvaz59ad3fynwk-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330746
