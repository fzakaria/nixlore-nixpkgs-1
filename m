From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: epy
Date: Tue, 24 Jun 2025 21:24:14 +0000
Message-ID: <419692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419692
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```sh
$ nix build .#epy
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
unpacking source archive /nix/store/f19ys3pxxxs59ykf3078018394hc5m6f-epy_reader-2023.6.11.tar.gz
source root is epy_reader-2023.6.11
setting SOURCE_DATE_EPOCH to timestamp 1686460172 of file "epy_reader-2023.6.11/src/epy_reader/reader.py"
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
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built epy_reader-2023.6.11-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for epy_reader-2023.6.11-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed epy_reader-2023.6.11-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11
checking for references to /build/ in /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11...
patching script interpreter paths in /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11
/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/unipath.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/compatibility_utils.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/mobi_split.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/mobiml2xhtml.py: interpreter directive changed from "#! /usr/bin/python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
stripping (with command strip and flags -S -p) in  /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/wip8ai25d02x9wphhm21bx58vvrqin4w-epy-2023.6.11-dist
checking for references to /build/ in /nix/store/wip8ai25d02x9wphhm21bx58vvrqin4w-epy-2023.6.11-dist...
patching script interpreter paths in /nix/store/wip8ai25d02x9wphhm21bx58vvrqin4w-epy-2023.6.11-dist
Rewriting #!/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13 to #!/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4
wrapping `/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/bin/epy'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: epy_reader.cli epy_reader.reader
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/cli.py", line 13, in <module>
    from epy_reader.state import State
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/state.py", line 8, in <module>
    from epy_reader.ebooks import Ebook
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/ebooks/__init__.py", line 10, in <module>
    from epy_reader.ebooks.azw import Azw
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/ebooks/azw.py", line 8, in <module>
    from epy_reader.tools import unpack_kindle_book
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/__init__.py", line 3, in <module>
    from epy_reader.tools.KindleUnpack.kindleunpack import unpackBook as unpack_kindle_book
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/kindleunpack.py", line 197, in <module>
    from .mobi_cover import CoverProcessor, get_image_type
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/mobi_cover.py", line 11, in <module>
    import imghdr
ModuleNotFoundError: No module named 'imghdr'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300571927

### Relevant log output
```console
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
unpacking source archive /nix/store/f19ys3pxxxs59ykf3078018394hc5m6f-epy_reader-2023.6.11.tar.gz
source root is epy_reader-2023.6.11
setting SOURCE_DATE_EPOCH to timestamp 1686460172 of file "epy_reader-2023.6.11/src/epy_reader/reader.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built epy_reader-2023.6.11-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for epy_reader-2023.6.11-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed epy_reader-2023.6.11-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11
checking for references to /build/ in /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11...
patching script interpreter paths in /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11
/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/mobiml2xhtml.py: interpreter directive changed from "#! /usr/bin/python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/unipath.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/compatibility_utils.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/mobi_split.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
stripping (with command strip and flags -S -p) in  /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib /nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/wip8ai25d02x9wphhm21bx58vvrqin4w-epy-2023.6.11-dist
checking for references to /build/ in /nix/store/wip8ai25d02x9wphhm21bx58vvrqin4w-epy-2023.6.11-dist...
patching script interpreter paths in /nix/store/wip8ai25d02x9wphhm21bx58vvrqin4w-epy-2023.6.11-dist
Rewriting #!/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13 to #!/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4
wrapping `/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/bin/epy'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: epy_reader.cli epy_reader.reader
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/cli.py", line 13, in <module>
    from epy_reader.state import State
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/state.py", line 8, in <module>
    from epy_reader.ebooks import Ebook
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/ebooks/__init__.py", line 10, in <module>
    from epy_reader.ebooks.azw import Azw
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/ebooks/azw.py", line 8, in <module>
    from epy_reader.tools import unpack_kindle_book
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/__init__.py", line 3, in <module>
    from epy_reader.tools.KindleUnpack.kindleunpack import unpackBook as unpack_kindle_book
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/kindleunpack.py", line 197, in <module>
    from .mobi_cover import CoverProcessor, get_image_type
  File "/nix/store/ah477lw7570adpccjzvjjz5nd77kgb3v-epy-2023.6.11/lib/python3.13/site-packages/epy_reader/tools/KindleUnpack/mobi_cover.py", line 11, in <module>
    import imghdr
ModuleNotFoundError: No module named 'imghdr'
```
### Additional context

The problem is [reported] upstream. Until another fix comes from there, we can
set the missing dependency explicitly.

[reported]: https://github.com/wustho/epy/issues/121

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.11 (Xantusia), 25.11.20250520.2795c50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source`

### Notify maintainers

@perstarkse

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419692
