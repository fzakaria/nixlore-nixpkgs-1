From: "taylrfnt" <taylrfnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yamlfix
Date: Mon, 10 Feb 2025 23:25:17 +0000
Message-ID: <381020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381020
X-GitHub-Login: taylrfnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Run the build of `yamlfix` with `nix-shell -p yamlfix` and it will fail with the following error:
```
error: builder for '/nix/store/ba3iipikn5243dsg6m742mkaf8mbmgqm-python3.13-yamlfix-1.16.0.drv' failed with exit code 1;
       last 25 log lines:
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/c58pgxyyagq8kgf2pylh43pkvr23dn4n-python3-3.13.1/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib/python3.13/site-packages/yamlfix/__init__.py", line 10, in <module>
       >     from yamlfix.services import fix_code, fix_files
       >   File "/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib/python3.13/site-packages/yamlfix/services.py", line 13, in <module>
       >     from yamlfix.adapters import SourceCodeFixer, Yaml
       >   File "/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib/python3.13/site-packages/yamlfix/adapters.py", line 14, in <module>
       >     from yamlfix.model import YamlfixConfig, YamlNodeStyle
       >   File "/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib/python3.13/site-packages/yamlfix/model.py", line 5, in <module>
       >     from maison.schema import ConfigSchema
       > ModuleNotFoundError: No module named 'maison.schema'
       For full logs, run 'nix log /nix/store/ba3iipikn5243dsg6m742mkaf8mbmgqm-python3.13-yamlfix-1.16.0.drv'.
error: 1 dependencies of derivation '/nix/store/kr2aahcr8cb380s4wskw6mrl03ch44r7-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/12xq3asfq46v2ilzlqzxf2dmfbijnwi8-darwin-system-25.05.0b6f96a.drv' failed to build
```
### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1954b0alivwx7fwsgg2jkwar5c7dg65c-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/unit/test_version.py"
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
Setting PDM_BUILD_SCM_VERSION to 1.16.0
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
 - Adding .pdm-build/yamlfix-1.16.0.dist-info/METADATA -> yamlfix-1.16.0.dist-info/METADATA
 - Adding .pdm-build/yamlfix-1.16.0.dist-info/WHEEL -> yamlfix-1.16.0.dist-info/WHEEL
 - Adding .pdm-build/yamlfix-1.16.0.dist-info/entry_points.txt -> yamlfix-1.16.0.dist-info/entry_points.txt
 - Adding .pdm-build/yamlfix-1.16.0.dist-info/licenses/LICENSE -> yamlfix-1.16.0.dist-info/licenses/LICENSE
 - Adding src/yamlfix/__init__.py -> yamlfix/__init__.py
 - Adding src/yamlfix/adapters.py -> yamlfix/adapters.py
 - Adding src/yamlfix/config.py -> yamlfix/config.py
 - Adding src/yamlfix/entrypoints/__init__.py -> yamlfix/entrypoints/__init__.py
 - Adding src/yamlfix/entrypoints/cli.py -> yamlfix/entrypoints/cli.py
 - Adding src/yamlfix/model.py -> yamlfix/model.py
 - Adding src/yamlfix/py.typed -> yamlfix/py.typed
 - Adding src/yamlfix/services.py -> yamlfix/services.py
 - Adding src/yamlfix/version.py -> yamlfix/version.py
 - Adding yamlfix-1.16.0.dist-info/RECORD -> yamlfix-1.16.0.dist-info/RECORD
 - Adding src/yamlfix/version.py -> yamlfix/version.py
 - Adding yamlfix-1.16.0.dist-info/RECORD -> yamlfix-1.16.0.dist-info/RECORD
Successfully built yamlfix-1.16.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for yamlfix-1.16.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed yamlfix-1.16.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-python3.13-yamlfix-1.16.0.drv-0/ in /nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0...
patching script interpreter paths in /nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0
stripping (with command strip and flags -S) in  /nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib /nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python>
checking for references to /private/tmp/nix-build-python3.13-yamlfix-1.16.0.drv-0/ in /nix/store/6had06cjan8krkybhx081ld1w4bwz19s-python3.13-yamlfix-1.16.0-dist...
patching script interpreter paths in /nix/store/6had06cjan8krkybhx081ld1w4bwz19s-python3.13-yamlfix-1.16.0-dist
Rewriting #!/nix/store/c58pgxyyagq8kgf2pylh43pkvr23dn4n-python3-3.13.1/bin/python3.13 to #!/nix/store/c58pgxyyagq8kgf2pylh43pkvr23dn4n-python3-3.13.1
wrapping `/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/bin/yamlfix'...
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
Check whether the following modules can be imported: yamlfix
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/c58pgxyyagq8kgf2pylh43pkvr23dn4n-python3-3.13.1/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib/python3.13/site-packages/yamlfix/__init__.py", line 10, in <module>
    from yamlfix.services import fix_code, fix_files
  File "/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib/python3.13/site-packages/yamlfix/services.py", line 13, in <module>
    from yamlfix.adapters import SourceCodeFixer, Yaml
  File "/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib/python3.13/site-packages/yamlfix/adapters.py", line 14, in <module>
    from yamlfix.model import YamlfixConfig, YamlNodeStyle
  File "/nix/store/va9gdnad95npp01sg3411ylaskwk2dv0-python3.13-yamlfix-1.16.0/lib/python3.13/site-packages/yamlfix/model.py", line 5, in <module>
    from maison.schema import ConfigSchema
ModuleNotFoundError: No module named 'maison.schema'
```
### Additional context

This appears to be a recent issue, I updated my flake over the weekend and had no problems rebuilding, I just tried again today and ran into this build failure.  I've had to disable this package for now, I don't have time to bisect for the offending change at the moment.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/m4wcdchjxw2fdyzjp8i6irpc613pchkr-source`

### Notify maintainers

@koozz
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381020
