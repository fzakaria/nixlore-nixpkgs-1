From: "jab" <jab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypy derivations produce broken python installation for x86_64-linux
Date: Sun, 14 Jan 2024 02:31:51 +0000
Message-ID: <280855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280855
X-GitHub-Login: jab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `x86_64-linux` pypy installations provided by the `pypy3.10` and `pypy3.9` derivations are broken such that `python -m sysconfig` (or equivalently `pypy3 -m sysconfig`) fails with:

    ModuleNotFoundError: No module named '_sysconfigdata__linux_x86_64-linux-gnu'

This causes lots of other functionality in the standard library to fail, e.g. `python -m venv foo`, `python -m ensurepip`, etc.

(Click to toggle example trace from a GitHub Actions 'ubuntu-latest' runner)
```
(nix:nix-shell-env) runner@fv-az1498-25:~$ pypy3.10 -VV
Python 3.10.12 (af44d0b8114cb82c40a07bb9ee9c1ca8a1b3688c, Jan 03 2024, 06:33:26)
[PyPy 7.3.12 with GCC 13.2.0]

(nix:nix-shell-env) runner@fv-az1498-25:~$ pypy3.10 -m sysconfig
Platform: "linux-x86_64"
Python version: "3.10"
Current installation scheme: "posix_prefix"

Traceback (most recent call last):
  File "/nix/store/m9iaqdg9qhj2qja69g0ni103ds6dax10-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/runpy.py", line 199, in _run_module_as_main
    return _run_code(code, main_globals, None,
  File "/nix/store/m9iaqdg9qhj2qja69g0ni103ds6dax10-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/runpy.py", line 86, in _run_code
    exec(code, run_globals)
  File "/nix/store/m9iaqdg9qhj2qja69g0ni103ds6dax10-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 832, in <module>
    _main()
  File "/nix/store/m9iaqdg9qhj2qja69g0ni103ds6dax10-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 826, in _main
    _print_dict('Paths', get_paths())
                         ^^^^^^^^^^^
  File "/nix/store/m9iaqdg9qhj2qja69g0ni103ds6dax10-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 586, in get_paths
    return _expand_vars(scheme, vars)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m9iaqdg9qhj2qja69g0ni103ds6dax10-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 225, in _expand_vars
    _extend_dict(vars, get_config_vars())
                       ^^^^^^^^^^^^^^^^^
  File "/nix/store/m9iaqdg9qhj2qja69g0ni103ds6dax10-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 642, in get_config_vars
    _init_posix(_CONFIG_VARS)
  File "/nix/store/m9iaqdg9qhj2qja69g0ni103ds6dax10-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 498, in _init_posix
    _temp = __import__(name, globals(), locals(), ['build_time_vars'], 0)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named '_sysconfigdata__linux_x86_64-linux-gnu'

(nix:nix-shell-env) runner@fv-az1498-25:~$ echo $?
1
```
### Steps to reproduce

Locally I can only test on 'aarch64-darwin' and this does not occur there, but I consistently reproduce this in GitHub Actions' 'ubuntu-latest' runners (which are x86_64) with Nix installed via https://github.com/DeterminateSystems/nix-installer-action, by running the following in an [SSH session](https://github.com/marketplace/actions/debugging-with-ssh):

1. `nix-shell -p pypy3.10 -p pypy3.9`
2. `pypy3.10 -m sysconfig`
3. `pypy3.9 -m sysconfig`

(Here is an associated `flake.lock` as well)
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1705175803,
        "narHash": "sha256-u+WX/r8j+jKef3IAVNWW8fznj7pn9kkaMtzjten2Qec=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "2284e61bd9df081fb2d4cc162b1d6b3d9752b02d",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-1018-azure, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/g16z4fs1mrbkxc4x6wm8xbrh13nc7aw4-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280855
