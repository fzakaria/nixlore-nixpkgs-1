From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.vllm
Date: Sat, 14 Sep 2024 05:51:17 +0000
Message-ID: <341748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341748
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
## mkShell, nix-shell -p, result the same
pkgs ? import <nixpkgs> {allowUnfree = true;}}:
(
  pkgs.buildFHSUserEnv {
    name = "vllm";
    targetPkgs = pkgs: (with pkgs; [
      git
      python3
      python312Packages.vllm
      vscode

   ]);
   runScript = "bash";
  }

).env 
```
### Build log
```
 nix-shell     
these 3 derivations will be built:
  /nix/store/9ilyc0x5np0q0y52rv5dxiaj30g2fvq8-python3.12-vllm-0.5.3.post1.drv
  /nix/store/0hb1miwfksnmxmdkhip8z262dry55gl9-vllm-usr-target.drv
  /nix/store/v3yw8ma3q25c714wsv5lkhhrcyb7d8fd-vllm-fhs.drv
building '/nix/store/9ilyc0x5np0q0y52rv5dxiaj30g2fvq8-python3.12-vllm-0.5.3.post1.drv'...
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
unpacking source archive /nix/store/g256k2mhcyfyiz1j06i590qkc0vm2h72-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/vllm/worker/xpu_worker.py
Running phase: patchPhase
applying patch /nix/store/s1jhfhiqhc2a4asww7ssj6jgnnfyli7m-0001-setup.py-don-t-ask-for-hipcc-version.patch
patching file setup.py
applying patch /nix/store/rgygdazkdpmg5kf5nxg3v6igra4l8wxf-0002-setup.py-nix-support-respect-cmakeFlags.patch
patching file setup.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...
No ROCm runtime is found, using ROCM_HOME='/nix/store/1w7sl37p0xrf6i7m4jzwd6nyqhbg5a8l-clr-6.0.2'
<string>:65: RuntimeWarning: Failed to embed commit hash:
[Errno 2] No such file or directory: 'git'
Traceback (most recent call last):
  File "/nix/store/513rk7p8n17499jglnavq46pkz5k1ab3-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 353, in <module>
    main()
  File "/nix/store/513rk7p8n17499jglnavq46pkz5k1ab3-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 335, in main
    json_out['return_val'] = hook(**hook_input['kwargs'])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/513rk7p8n17499jglnavq46pkz5k1ab3-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 118, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/llgbdr264r5ih0d19ii7k5c1ankxh9sv-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 327, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/llgbdr264r5ih0d19ii7k5c1ankxh9sv-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 297, in _get_build_requires
    self.run_setup()
  File "/nix/store/llgbdr264r5ih0d19ii7k5c1ankxh9sv-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 313, in run_setup
    exec(code, locals())
  File "<string>", line 472, in <module>
  File "<string>", line 393, in get_vllm_version
RuntimeError: Unknown runtime environment

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
error: builder for '/nix/store/9ilyc0x5np0q0y52rv5dxiaj30g2fvq8-python3.12-vllm-0.5.3.post1.drv' failed with exit code 1;
       last 10 log lines:
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/llgbdr264r5ih0d19ii7k5c1ankxh9sv-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 297, in _get_build_requires
       >     self.run_setup()
       >   File "/nix/store/llgbdr264r5ih0d19ii7k5c1ankxh9sv-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 313, in run_setup
       >     exec(code, locals())
       >   File "<string>", line 472, in <module>
       >   File "<string>", line 393, in get_vllm_version
       > RuntimeError: Unknown runtime environment
       >
       > ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
       For full logs, run 'nix log /nix/store/9ilyc0x5np0q0y52rv5dxiaj30g2fvq8-python3.12-vllm-0.5.3.post1.drv'.
error: 1 dependencies of derivation '/nix/store/0hb1miwfksnmxmdkhip8z262dry55gl9-vllm-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v3yw8ma3q25c714wsv5lkhhrcyb7d8fd-vllm-fhs.drv' failed to build
~/endpoints  took 4s 
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@happysalada
@CertainLach

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.49, NixOS, 24.11 (Vicuna), 24.11.20240906.574d1ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/5w3dp0m37794iffsbm9vd9f1xmmhda6i-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341748
