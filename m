From: "Ciznia" <Ciznia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: autocpu-freg
Date: Tue, 25 Mar 2025 13:43:49 +0000
Message-ID: <393080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393080
X-GitHub-Login: Ciznia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

nix build -A auto-cpufreq

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/319zl4p7bnhmmkcaqbkvrzvva6nc05wh-python3.12-auto-cpufreq-2.5.0.drv
building '/nix/store/319zl4p7bnhmmkcaqbkvrzvva6nc05wh-python3.12-auto-cpufreq-2.5.0.drv'...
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
unpacking source archive /nix/store/qrrq47hr7r9y4qjg5922gxw5wrwldncj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/snap/snapcraft.yaml"
Running phase: patchPhase
applying patch /nix/store/9ba6hswwm8jid3nilzkc8vzpfwd1wls3-fix-version-output.patch
patching file auto_cpufreq/core.py
applying patch /nix/store/cmjp8pg2g0qrpkkhsdh30jr91g1hgvvl-prevent-install-and-copy.patch
patching file auto_cpufreq/core.py
Hunk #1 succeeded at 272 (offset -5 lines).
Hunk #2 succeeded at 295 (offset -5 lines).
Hunk #3 succeeded at 328 (offset -5 lines).
applying patch /nix/store/a074np2lay9advcldr88n4ksk7wz88sz-prevent-update.patch
patching file auto_cpufreq/bin/auto_cpufreq.py
Hunk #1 succeeded at 151 (offset 2 lines).
patching file auto_cpufreq/core.py
Hunk #2 succeeded at 99 with fuzz 1 (offset -5 lines).
patching file poetry.lock
patching file pyproject.toml
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.5.0
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built auto_cpufreq-2.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for auto_cpufreq-2.5.0-py3-none-any.whl
  - psutil<7.0.0,>=6.0.0 not satisfied by version 7.0.0
error: builder for '/nix/store/319zl4p7bnhmmkcaqbkvrzvva6nc05wh-python3.12-auto-cpufreq-2.5.0.drv' failed with exit code 1;
       last 25 log lines:
       > Hunk #3 succeeded at 328 (offset -5 lines).
       > applying patch /nix/store/a074np2lay9advcldr88n4ksk7wz88sz-prevent-update.patch
       > patching file auto_cpufreq/bin/auto_cpufreq.py
       > Hunk #1 succeeded at 151 (offset 2 lines).
       > patching file auto_cpufreq/core.py
       > Hunk #2 succeeded at 99 with fuzz 1 (offset -5 lines).
       > patching file poetry.lock
       > patching file pyproject.toml
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.5.0
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built auto_cpufreq-2.5.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for auto_cpufreq-2.5.0-py3-none-any.whl
       >   - psutil<7.0.0,>=6.0.0 not satisfied by version 7.0.0
       For full logs, run 'nix log /nix/store/319zl4p7bnhmmkcaqbkvrzvva6nc05wh-python3.12-auto-cpufreq-2.5.0.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393080
