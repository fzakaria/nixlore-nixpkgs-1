From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Fri, 08 Nov 2024 11:12:39 +0000
Message-ID: <323382.rc1834163778@nixpkgs.nixlore.dev>
In-Reply-To: <323382.rc1832814158@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.rc1832814158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1834163778
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nixosTests,
> +  buildPythonPackage,
> +  mozjpeg,
> +  cmake,
> +}:
> +buildPythonPackage rec {
> +  pname = "mozjpeg_lossless_optimization";
> +  version = "1.1.3";

Using `pyproject = true` leads to the following error:

```
   1   │ Sourcing python-remove-tests-dir-hook
   2   │ Sourcing python-catch-conflicts-hook.sh
   3   │ Sourcing python-remove-bin-bytecode-hook.sh
   4   │ Sourcing pypa-build-hook
   5   │ Using pypaBuildPhase
   6   │ Sourcing python-runtime-deps-check-hook
   7   │ Using pythonRuntimeDepsCheckHook
   8   │ Sourcing pypa-install-hook
   9   │ Using pypaInstallPhase
  10   │ Sourcing python-imports-check-hook.sh
  11   │ Using pythonImportsCheckPhase
  12   │ Sourcing python-namespaces-hook
  13   │ Sourcing python-catch-conflicts-hook.sh
  14   │ Sourcing pytest-check-hook
  15   │ Using pytestCheckPhase
  16   │ Running phase: unpackPhase
  17   │ @nix { "action": "setPhase", "phase": "unpackPhase" }
  18   │ unpacking source archive /nix/store/f2z0rsxp29k6kkn7q5xf9h9bsqnj7vf4-source
  19   │ source root is source
  20   │ setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_mozjpeg_opti.py
  21   │ Running phase: patchPhase
  22   │ @nix { "action": "setPhase", "phase": "patchPhase" }
  23   │ Running phase: updateAutotoolsGnuConfigScriptsPhase
  24   │ @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
  25   │ Running phase: configurePhase
  26   │ @nix { "action": "setPhase", "phase": "configurePhase" }
  27   │ no configure script, doing nothing
  28   │ Running phase: buildPhase
  29   │ @nix { "action": "setPhase", "phase": "buildPhase" }
  30   │ Executing pypaBuildPhase
  31   │ Creating a wheel...
  32   │ * Getting build dependencies for wheel...
  33   │
  34   │ Traceback (most recent call last):
  35   │   File "/nix/store/0xhx8c69s82819wx8jw0ddbd2ad83s0s-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
  36   │     raise BackendUnavailable(
  37   │ pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'
  38   │
  39   │ ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
```
