From: "jamestrew" <jamestrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pulsectl-asyncio
Date: Sat, 08 Feb 2025 03:11:15 +0000
Message-ID: <380269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380269
X-GitHub-Login: jamestrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Run `nix-shell -p python312Packages.pulsectl-asyncio`

Also running `sudo nixos-rebuild switch --flake . --upgrade` using `nixpkgs.url = "nixpkgs/nixos-unstable";`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

287957739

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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sn79ncx1qsqa26b2swp9rvi64p0iz5fj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_examples.py"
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
running egg_info
creating pulsectl_asyncio.egg-info
writing pulsectl_asyncio.egg-info/PKG-INFO
writing dependency_links to pulsectl_asyncio.egg-info/dependency_links.txt
writing requirements to pulsectl_asyncio.egg-info/requires.txt
writing top-level names to pulsectl_asyncio.egg-info/top_level.txt
writing manifest file 'pulsectl_asyncio.egg-info/SOURCES.txt'
reading manifest file 'pulsectl_asyncio.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'pulsectl_asyncio.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/pulsectl_asyncio
copying pulsectl_asyncio/pulsectl_async.py -> build/lib/pulsectl_asyncio
copying pulsectl_asyncio/__init__.py -> build/lib/pulsectl_asyncio
copying pulsectl_asyncio/pa_asyncio_mainloop.py -> build/lib/pulsectl_asyncio
running egg_info
writing pulsectl_asyncio.egg-info/PKG-INFO
writing dependency_links to pulsectl_asyncio.egg-info/dependency_links.txt
writing requirements to pulsectl_asyncio.egg-info/requires.txt
writing top-level names to pulsectl_asyncio.egg-info/top_level.txt
reading manifest file 'pulsectl_asyncio.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'pulsectl_asyncio.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/pulsectl_asyncio
copying build/lib/pulsectl_asyncio/pulsectl_async.py -> build/bdist.linux-x86_64/wheel/./pulsectl_asyncio
copying build/lib/pulsectl_asyncio/__init__.py -> build/bdist.linux-x86_64/wheel/./pulsectl_asyncio
copying build/lib/pulsectl_asyncio/pa_asyncio_mainloop.py -> build/bdist.linux-x86_64/wheel/./pulsectl_asyncio
running install_egg_info
Copying pulsectl_asyncio.egg-info to build/bdist.linux-x86_64/wheel/./pulsectl_asyncio-1.2.2-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pulsectl_asyncio-1.2.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-x6gmzwbd/pulsectl_asyncio-1.2.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pulsectl_asyncio/__init__.py'
adding 'pulsectl_asyncio/pa_asyncio_mainloop.py'
adding 'pulsectl_asyncio/pulsectl_async.py'
adding 'pulsectl_asyncio-1.2.2.dist-info/LICENSE'
adding 'pulsectl_asyncio-1.2.2.dist-info/METADATA'
adding 'pulsectl_asyncio-1.2.2.dist-info/WHEEL'
adding 'pulsectl_asyncio-1.2.2.dist-info/top_level.txt'
adding 'pulsectl_asyncio-1.2.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built pulsectl_asyncio-1.2.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pulsectl_asyncio-1.2.2-py3-none-any.whl
  - pulsectl<=24.11.0,>=23.5.0 not satisfied by version 24.12.0
```
### Additional context

Still very new to nixos so user error is a possibility

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250206.550e11f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/jikwlrw0jza2k220nfc3zhgyni1j2mcl-source`

### Notify maintainers

@fabaff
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380269
