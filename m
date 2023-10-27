From: "mirosval" <mirosval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poetry depends on `python-build` that's too recent
Date: Fri, 27 Oct 2023 11:43:44 +0000
Message-ID: <263774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263774
X-GitHub-Login: mirosval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Poetry depends on `python-build` ([Original](https://github.com/pypa/build), [nixpkgs](https://github.com/NixOS/nixpkgs/blame/nixos-unstable/pkgs/development/python-modules/build/default.nix#L98)) `0.10`, but the currently available version in nixpkgs unstable is `1.0.3`. This breaks the installation of some packages through poetry from nixpkgs unstable with the following error:

```
Can't instantiate abstract class IsolatedEnv with abstract methods make_extra_environ, python_executable
```

This is discussed in [Poetry GH Issues](https://github.com/python-poetry/poetry/issues/8434) and the suggestion is to downgrade to the previous `build` version (0.10.0)

### Steps To Reproduce
Steps to reproduce the behavior:

Flake 
```nix
{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            python311Full
            poetry
          ];
        };
      });
}
```

pyproject.toml
```toml
[tool.poetry]
name = "poetry"
version = "0.1.0"
description = ""
authors = [""]
readme = "README.md"

[tool.poetry.dependencies]
python = "^3.11"
lazy-object-proxy = "1.9.0"


[build-system]
requires = ["poetry-core"]
build-backend = "poetry.core.masonry.api"
```
Run:
```shell
poetry install
```

Result:
```shell
Installing dependencies from lock file

Package operations: 1 install, 0 updates, 0 removals

  • Installing lazy-object-proxy (1.9.0): Failed

  TypeError

  Can't instantiate abstract class IsolatedEnv with abstract methods make_extra_environ, python_executable

  at /nix/store/6gvvvd246y23ljl95v8p8a1alxbdnq60-python3.11-poetry-1.6.1/lib/python3.11/site-packages/poetry/installation/chef.py:109 in _prepare
      105│     ) -> Path:
      106│         from subprocess import CalledProcessError
      107│
      108│         with ephemeral_environment(self._env.python) as venv:
    → 109│             env = IsolatedEnv(venv, self._pool)
      110│             builder = ProjectBuilder(
      111│                 directory,
      112│                 python_executable=env.executable,
      113│                 scripts_dir=env.scripts_dir,

```

### Expected behavior
Install should not fail.

### Notify maintainers
@jbaum98 
@dotlambda 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/j0jlb33bm31w347w43051hbffgh616jr-source`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263774
