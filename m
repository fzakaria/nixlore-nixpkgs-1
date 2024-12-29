From: "phirsch" <phirsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: open-interpreter
Date: Sun, 29 Dec 2024 08:46:40 +0000
Message-ID: <369036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369036
X-GitHub-Login: phirsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build nixpkgs/634fd46801442d760e09493a794c4f15db2d0cbb#open-interpreter` (note: identical result if using `nix build -option sandbox true`)

## Build log

Build Log
```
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
unpacking source archive /nix/store/ckxk49ycd49grfcffs330qp8vynax55g-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_interpreter.py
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
* Building wheel...
Successfully built open_interpreter-0.3.6-py3-none-any.whl
Finished creating a wheel...
/tmp/nix-build-python3.12-open-interpreter-0.3.6.drv-0/source/dist /tmp/nix-build-python3.12-open-interpreter-0.3.6.drv-0/source
Unpacking to: unpacked/open_interpreter-0.3.6...OK
Repacking wheel as ./open_interpreter-0.3.6-py3-none-any.whl...OK
/tmp/nix-build-python3.12-open-interpreter-0.3.6.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for open_interpreter-0.3.6-py3-none-any.whl
  - tiktoken<0.8.0,>=0.7.0 not satisfied by version 0.8.0
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-50-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@happysalada

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369036
