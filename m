From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Mon, 05 May 2025 06:05:15 +0000
Message-ID: <395656.c2849993655@nixpkgs.nixlore.dev>
In-Reply-To: <395656@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#issuecomment-2849993655
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  pythonImportsCheck = [ "better_control" ];
  nativeCheckInputs = [
    python3Packages.pytestCheckHook
    versionCheckHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/control";
  versionCheckProgramArg = "--version"; 
```
versionCheckProgram is not implemented as the --version flag doesn't exist in the app

pythonImportsCheck is giving me this error.
```
error: builder for '/nix/store/l1nwcjja0ngi2y6fc3krwx49bq3m0fnh-better-control-v6.11.4.drv' failed with exit code 1;
       last 25 log lines:
       > patching script interpreter paths in /nix/store/kzi1sm10cbxd72p5zyhl9v3fvfp6kbgc-better-control-v6.11.4
       > /nix/store/kzi1sm10cbxd72p5zyhl9v3fvfp6kbgc-better-control-v6.11.4/share/better-control/better_control.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
       > stripping (with command strip and flags -S -p) in  /nix/store/kzi1sm10cbxd72p5zyhl9v3fvfp6kbgc-better-control-v6.11.4/bin
       > Rewriting #!/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3 to #!/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9
       > wrapping `/nix/store/kzi1sm10cbxd72p5zyhl9v3fvfp6kbgc-better-control-v6.11.4/share/better-control/better_control.py'...
       > Rewriting #!/bin/bash to #!/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no installcheck target in Makefile, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: better_control
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'better_control'
       For full logs, run:
         nix log /nix/store/l1nwcjja0ngi2y6fc3krwx49bq3m0fnh-better-control-v6.11.4.drv

```
This is why I would prefer to not add any tests.

Sorry for the late update!
