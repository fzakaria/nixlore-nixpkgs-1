From: "sshilovsky" <sshilovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pyroma
Date: Thu, 11 Apr 2024 10:50:01 +0000
Message-ID: <303325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303325
X-GitHub-Login: sshilovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p python312Packages.pyroma`

### Build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/jkq64wpc3bc38c077jimzwf30cqpxbza-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/setup.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing setuptoolsBuildPhase
...skipping...
checking for references to /build/ in /nix/store/29nlrihpznzq5b1k562fyqh00j0q7zgp-python3.12-pyroma-3.2-dist...
patching script interpreter paths in /nix/store/29nlrihpznzq5b1k562fyqh00j0q7zgp-python3.12-pyroma-3.2-dist
Rewriting #!/nix/store/rp1qgjmhl32dmh927q5cgymbgp4jgm8r-python3-3.12.2/bin/python3.12 to #!/nix/store/rp1qgjmhl32dmh92>
wrapping `/nix/store/8d38ymyz9ryv4p041csni36gflisn1f2-python3.12-pyroma-3.2/bin/pyroma'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
E
======================================================================
ERROR: pyroma (unittest.loader._FailedTest.pyroma)
----------------------------------------------------------------------
ImportError: Failed to import test module: pyroma
Traceback (most recent call last):
  File "/nix/store/rp1qgjmhl32dmh927q5cgymbgp4jgm8r-python3-3.12.2/lib/python3.12/unittest/loader.py", line 137, in lo>
    module = __import__(module_name)
             ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/pyroma/__init__.py", line 4, in <module>
    from pyroma import projectdata, distributiondata, pypidata, ratings
  File "/build/source/pyroma/projectdata.py", line 8, in <module>
    from distutils import core
ModuleNotFoundError: No module named 'distutils'


----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/jkq64wpc3bc38c077jimzwf30cqpxbza-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/setup.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing setuptoolsBuildPhase
```
### Additional information

builds fine with python 3.11

### Notify maintainers
@kamadorueda

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.5060.617579a78725`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(sh): `""`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303325
