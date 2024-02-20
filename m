From: "ElleNajt" <ElleNajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ibis-framework: 7.1.0 -> 8.0.0
Date: Tue, 20 Feb 2024 01:33:32 +0000
Message-ID: <288207.rc1495140104@nixpkgs.nixlore.dev>
In-Reply-To: <288207.patch.14980426d44d@nixpkgs.nixlore.dev>
References: <288207@nixpkgs.nixlore.dev> <288207.patch.14980426d44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288207#discussion_r1495140104
X-GitHub-Login: ElleNajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -188,20 +181,22 @@ buildPythonPackage rec {
> [...]
> +      pyspark = [ pyspark sqlalchemy packaging ];
> +      snowflake = [ snowflake-connector-python snowflake-sqlalchemy sqlalchemy-views packaging ];
> +      sqlite = [ regex sqlalchemy sqlalchemy-views ];
>        trino = [ trino-python-client sqlalchemy sqlalchemy-views ];
> -      visualization = [ graphviz-nox ];
> +      visualization = [ graphviz ];
>        decompiler = [ black ];
> +      examples = [ pins ];

I think this should also depend on `gcsfs`, since Ibis depends on pins with the `gcs` extra:
https://github.com/ibis-project/ibis/blob/8.0.0/pyproject.toml#L77
which enables the `gcsfs` package:
https://github.com/rstudio/pins-python/blob/v0.8.4/setup.cfg#L45-L46

Without this this script fails:
```python 
import ibis
import ibis.examples as ex

print(ibis.__version__)
name_basics = ex.imdb_name_basics.fetch()
print(name_basics)
```
with the following error message:
```
Traceback (most recent call last):
  File "/nix/store/zqyy6lznzwb2nyjnbwcf68xb54nz880a-python3-3.11.7-env/lib/python3.11/site-packages/fsspec/registry.py", line 235, in get_filesystem_class
    register_implementation(protocol, _import_class(bit["class"]))
                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zqyy6lznzwb2nyjnbwcf68xb54nz880a-python3-3.11.7-env/lib/python3.11/site-packages/fsspec/registry.py", line 270, in _import_class
    mod = importlib.import_module(mod)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/flkpbg20pfzfa9f2lwzrzjl718i2ccw7-python3-3.11.7/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'gcsfs'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "..../test.py", line 9, in <module>
    name_basics = ex.imdb_name_basics.fetch()
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zqyy6lznzwb2nyjnbwcf68xb54nz880a-python3-3.11.7-env/lib/python3.11/site-packages/ibis/examples/__init__.py", line 43, in fetch
    board = _get_board()
            ^^^^^^^^^^^^
  File "/nix/store/zqyy6lznzwb2nyjnbwcf68xb54nz880a-python3-3.11.7-env/lib/python3.11/site-packages/ibis/examples/__init__.py", line 121, in _get_board
    return pins.board(
           ^^^^^^^^^^^
  File "/nix/store/zqyy6lznzwb2nyjnbwcf68xb54nz880a-python3-3.11.7-env/lib/python3.11/site-packages/pins/constructors.py", line 143, in board
    fs = fsspec.filesystem(protocol, **storage_options)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zqyy6lznzwb2nyjnbwcf68xb54nz880a-python3-3.11.7-env/lib/python3.11/site-packages/fsspec/registry.py", line 289, in filesystem
    cls = get_filesystem_class(protocol)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zqyy6lznzwb2nyjnbwcf68xb54nz880a-python3-3.11.7-env/lib/python3.11/site-packages/fsspec/registry.py", line 237, in get_filesystem_class
    raise ImportError(bit["err"]) from e
ImportError: Please install gcsfs to access Google Storage
```
This is the nix shell I'm using to run this python code.
```
let
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/dotlambda/nixpkgs/archive/45487756a74b6204e9e41754962b3a772cc17808.tar.gz";
    sha256 = "0jm49i893b3ks8rmzz42haxn88w604q4hn64gifnqpn70nbxzqkh";
  }) { config.allowBroken = true; };
  python-with-packages = pkgs.python3.withPackages (p: with p; [
    pandas
    numpy
    scikit-learn
    matplotlib
    ibis-framework
    # gcsfs
  ]
  ++ ibis-framework.optional-dependencies.duckdb
  ++ ibis-framework.optional-dependencies.examples
  );
in pkgs.mkShell {
  buildInputs = [ python-with-packages ];
}
```
Uncommenting gcsfs fixes this issue.
