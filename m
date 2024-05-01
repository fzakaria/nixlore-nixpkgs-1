From: "acristoffers" <acristoffers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: poetry
Date: Wed, 01 May 2024 08:47:29 +0000
Message-ID: <308213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308213
X-GitHub-Login: acristoffers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build poetry

### Build log
```
this derivation will be built:
  /nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv
building '/nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv' on 'ssh-ng://Alan-NixOS-Elemental'...
copying 0 paths...
building '/nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv'...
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/c7cfw7pcxvvvpqfy9mj4a4cm6avzm537-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/vcs/git/test_system.py
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...
* Building wheel...
Successfully built poetry-1.8.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for poetry-1.8.2-py3-none-any.whl
  - dulwich<0.22.0,>=0.21.2 not satisfied by version 0.22.1
error: build of '/nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv' on 'ssh-ng://Alan-NixOS-Elemental' failed: builder for '/nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv' failed with exit code 1;
       last 10 log lines:
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built poetry-1.8.2-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for poetry-1.8.2-py3-none-any.whl
       >   - dulwich<0.22.0,>=0.21.2 not satisfied by version 0.22.1
       For full logs, run 'nix log /nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv'.
error: builder for '/nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv' failed with exit code 1
```
### Additional context

It seems that dulwich version 0.21.7 is on the nixstore (confirmed inside python), so I don't know where version 0.22.1 is even coming from.

### Notify maintainers

@jakewaksbaum <-- user does not exist
@dotlambda

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-valve3, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/alan/.nix-defexpr/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308213
