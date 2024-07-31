From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 17:36:40 +0000
Message-ID: <330747.c2261026277@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261026277
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if that is what you meant, but using `mlflow` doesn't work on any python version 3.9 to 3.13, but for a variety of reasons.

Python 3.9
```
[romeo@Romeo-P1 ~]$ nix-shell -p python39Packages.mlflow --run "mlflow server"
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/c3an370jx0y9g8wp0snpvvz0wk05ib70-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:353:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/c3an370jx0y9g8wp0snpvvz0wk05ib70-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:400:7:
          399|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          400|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          401|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: ipython-8.20.0 not supported for interpreter python3.9
```
Python 3.10
```
[romeo@Romeo-P1 ~]$ nix-shell -p python310Packages.mlflow --run "mlflow server"
Traceback (most recent call last):
  File "/nix/store/3wmax89gcjq9wnfwa1k7fd5pflzwvrnb-python3.10-mlflow-2.10.2/bin/.mlflow-wrapped", line 6, in <module>
    from mlflow.cli import cli
  File "/nix/store/3wmax89gcjq9wnfwa1k7fd5pflzwvrnb-python3.10-mlflow-2.10.2/lib/python3.10/site-packages/mlflow/__init__.py", line 44, in <module>
    from mlflow import (
  File "/nix/store/3wmax89gcjq9wnfwa1k7fd5pflzwvrnb-python3.10-mlflow-2.10.2/lib/python3.10/site-packages/mlflow/models/__init__.py", line 45, in <module>
    from mlflow.utils.environment import infer_pip_requirements
  File "/nix/store/3wmax89gcjq9wnfwa1k7fd5pflzwvrnb-python3.10-mlflow-2.10.2/lib/python3.10/site-packages/mlflow/utils/environment.py", line 17, in <module>
    from mlflow.utils.requirements_utils import (
  File "/nix/store/3wmax89gcjq9wnfwa1k7fd5pflzwvrnb-python3.10-mlflow-2.10.2/lib/python3.10/site-packages/mlflow/utils/requirements_utils.py", line 20, in <module>
    import pkg_resources  # noqa: TID251
ModuleNotFoundError: No module named 'pkg_resources'
```
Python 3.11
```
[romeo@Romeo-P1 ~]$ nix-shell -p python311Packages.mlflow --run "mlflow server"
Traceback (most recent call last):
  File "/nix/store/3zkbxgfqx54pys6d6klfqrgxxkf18qys-python3.11-mlflow-2.10.2/bin/.mlflow-wrapped", line 6, in <module>
    from mlflow.cli import cli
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
Python 3.12
```
[romeo@Romeo-P1 ~]$ nix-shell -p python312Packages.mlflow --run "mlflow server"
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/c3an370jx0y9g8wp0snpvvz0wk05ib70-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:353:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/c3an370jx0y9g8wp0snpvvz0wk05ib70-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:400:7:
          399|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          400|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          401|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘python3.12-pbr-6.0.0’ in /nix/store/c3an370jx0y9g8wp0snpvvz0wk05ib70-nixpkgs/nixpkgs/pkgs/development/python-modules/pbr/default.nix:33 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
Python 3.13
```
[romeo@Romeo-P1 ~]$ nix-shell -p python313Packages.mlflow --run "mlflow server"
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/c3an370jx0y9g8wp0snpvvz0wk05ib70-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:353:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/c3an370jx0y9g8wp0snpvvz0wk05ib70-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:400:7:
          399|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          400|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          401|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘python3.13-pbr-6.0.0’ in /nix/store/c3an370jx0y9g8wp0snpvvz0wk05ib70-nixpkgs/nixpkgs/pkgs/development/python-modules/pbr/default.nix:33 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
[romeo@Romeo-P1 ~]$ 
```
