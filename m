From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Wed, 21 May 2025 01:44:58 +0000
Message-ID: <409244.rc2099140431@nixpkgs.nixlore.dev>
In-Reply-To: <409244.rc2099111680@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev> <409244.rc2099111680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#discussion_r2099140431
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> + fetchPypi,
> + pymupdf
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pymupdf4llm";
> +  version = "0.0.24";
> +

setting `pyproject = true` results in a build error.

What do you think I should do?
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/kp1a2x3c170n1aa9hs8l52kakxvjh9lw-python3.13-pymupdf4llm-0.0.24.drv^*'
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qqb8yjnfkqs8q90zih6g7hzm6m5ilbwp-source
source root is source/pymupdf4llm
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/pymupdf4llm/setup.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/f061psi4r8c844nk0if3hdkcc6flyh39-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'

ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
```
