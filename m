From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpy-cli: init at 1.1.0
Date: Thu, 28 Mar 2024 07:08:58 +0000
Message-ID: <291422.rc1542416604@nixpkgs.nixlore.dev>
In-Reply-To: <291422.rc1542159935@nixpkgs.nixlore.dev>
References: <291422@nixpkgs.nixlore.dev> <291422.rc1542159935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291422#discussion_r1542416604
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httpy-cli/package.nix b/pkgs/by-name/ht/httpy-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +, python3Packages
> +, fetchPypi
> + }:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "httpy-cli";
> +  version = "1.1.0";
> +  format = "setuptools";

```
this derivation will be built:
  /nix/store/bg3qa1a09sig1sw0gmvr496jwfnxgw80-python3.11-httpy-cli-1.1.0.drv
these 5 paths will be fetched (0.14 MiB download, 0.84 MiB unpacked):
  /nix/store/hb6bxbfjdzysgfv9r5r6w8zyvpfynans-pypa-build-hook.sh
  /nix/store/m3smb9y6q0hvp1z3gwzh4mzz56swrb45-python-runtime-deps-check-hook.sh
  /nix/store/03gjlnbiwd01mxa42y5r7dchvnhy61cb-python3.11-build-1.0.3
  /nix/store/5gfnjgbnysagg726a7s8jf52zrpwn1dw-python3.11-packaging-23.2
  /nix/store/pnaj399xsswrxg938lgx8f4xi1b8ryfl-python3.11-pyproject-hooks-1.0.0
copying path '/nix/store/5gfnjgbnysagg726a7s8jf52zrpwn1dw-python3.11-packaging-23.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pnaj399xsswrxg938lgx8f4xi1b8ryfl-python3.11-pyproject-hooks-1.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m3smb9y6q0hvp1z3gwzh4mzz56swrb45-python-runtime-deps-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/03gjlnbiwd01mxa42y5r7dchvnhy61cb-python3.11-build-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/hb6bxbfjdzysgfv9r5r6w8zyvpfynans-pypa-build-hook.sh' from 'https://cache.nixos.org'...
building '/nix/store/bg3qa1a09sig1sw0gmvr496jwfnxgw80-python3.11-httpy-cli-1.1.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/8yyj0dkn1p1laqb04vnn0nlkh0487ax5-httpy-cli-1.1.0.tar.gz
source root is httpy-cli-1.1.0
setting SOURCE_DATE_EPOCH to timestamp 1680789829 of file httpy-cli-1.1.0/setup.cfg
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/pnaj399xsswrxg938lgx8f4xi1b8ryfl-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_impl.py", line 321, in _call_hook
    raise BackendUnavailable(data.get('traceback', ''))
pyproject_hooks._impl.BackendUnavailable: Traceback (most recent call last):
  File "/nix/store/pnaj399xsswrxg938lgx8f4xi1b8ryfl-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 77, in _build_backend
    obj = import_module(mod_path)
          ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'setuptools'

ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
error: builder for '/nix/store/bg3qa1a09sig1sw0gmvr496jwfnxgw80-python3.11-httpy-cli-1.1.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'setuptools'
       >
       > ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
       For full logs, run 'nix log /nix/store/bg3qa1a09sig1sw0gmvr496jwfnxgw80-python3.11-httpy-cli-1.1.0.drv'.

```
