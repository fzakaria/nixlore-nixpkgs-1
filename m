From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pygreat
Date: Tue, 18 Feb 2025 14:45:47 +0000
Message-ID: <383123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383123
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

nix-build -A pygreat

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290002298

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
unpacking source archive /nix/store/zmik4bj8zq18lnbpns9rniz36brpr3q4-source
source root is source/host
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/host/setup.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating pygreat.egg-info
writing pygreat.egg-info/PKG-INFO
writing dependency_links to pygreat.egg-info/dependency_links.txt
writing requirements to pygreat.egg-info/requires.txt
writing top-level names to pygreat.egg-info/top_level.txt
writing manifest file 'pygreat.egg-info/SOURCES.txt'
reading manifest file 'pygreat.egg-info/SOURCES.txt'
writing manifest file 'pygreat.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/pygreat
copying pygreat/__init__.py -> build/lib/pygreat
copying pygreat/board.py -> build/lib/pygreat
copying pygreat/comms.py -> build/lib/pygreat
copying pygreat/errors.py -> build/lib/pygreat
creating build/lib/pygreat/classes
copying pygreat/classes/__init__.py -> build/lib/pygreat/classes
copying pygreat/classes/core.py -> build/lib/pygreat/classes
creating build/lib/pygreat/comms_backends
copying pygreat/comms_backends/__init__.py -> build/lib/pygreat/comms_backends
copying pygreat/comms_backends/usb.py -> build/lib/pygreat/comms_backends
copying pygreat/comms_backends/usb1.py -> build/lib/pygreat/comms_backends
running egg_info
writing pygreat.egg-info/PKG-INFO
writing dependency_links to pygreat.egg-info/dependency_links.txt
writing requirements to pygreat.egg-info/requires.txt
writing top-level names to pygreat.egg-info/top_level.txt
reading manifest file 'pygreat.egg-info/SOURCES.txt'
writing manifest file 'pygreat.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/pygreat
copying build/lib/pygreat/__init__.py -> build/bdist.linux-x86_64/wheel/./pygreat
copying build/lib/pygreat/board.py -> build/bdist.linux-x86_64/wheel/./pygreat
copying build/lib/pygreat/comms.py -> build/bdist.linux-x86_64/wheel/./pygreat
copying build/lib/pygreat/errors.py -> build/bdist.linux-x86_64/wheel/./pygreat
creating build/bdist.linux-x86_64/wheel/pygreat/classes
copying build/lib/pygreat/classes/__init__.py -> build/bdist.linux-x86_64/wheel/./pygreat/classes
copying build/lib/pygreat/classes/core.py -> build/bdist.linux-x86_64/wheel/./pygreat/classes
creating build/bdist.linux-x86_64/wheel/pygreat/comms_backends
copying build/lib/pygreat/comms_backends/__init__.py -> build/bdist.linux-x86_64/wheel/./pygreat/comms_backends
copying build/lib/pygreat/comms_backends/usb.py -> build/bdist.linux-x86_64/wheel/./pygreat/comms_backends
copying build/lib/pygreat/comms_backends/usb1.py -> build/bdist.linux-x86_64/wheel/./pygreat/comms_backends
running install_egg_info
Copying pygreat.egg-info to build/bdist.linux-x86_64/wheel/./pygreat-2024.0.3-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pygreat-2024.0.3.dist-info/WHEEL
creating '/build/source/host/dist/.tmp-4d4a88y6/pygreat-2024.0.3-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pygreat/__init__.py'
adding 'pygreat/board.py'
adding 'pygreat/comms.py'
adding 'pygreat/errors.py'
adding 'pygreat/classes/__init__.py'
adding 'pygreat/classes/core.py'
adding 'pygreat/comms_backends/__init__.py'
adding 'pygreat/comms_backends/usb.py'
adding 'pygreat/comms_backends/usb1.py'
adding 'pygreat-2024.0.3.dist-info/METADATA'
adding 'pygreat-2024.0.3.dist-info/WHEEL'
adding 'pygreat-2024.0.3.dist-info/top_level.txt'
adding 'pygreat-2024.0.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built pygreat-2024.0.3-py3-none-any.whl
Finished creating a wheel...
/build/source/host/dist /build/source/host
Unpacking to: unpacked/pygreat-2024.0.3...OK
Repacking wheel as ./pygreat-2024.0.3-py3-none-any.whl...OK
/build/source/host
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pygreat-2024.0.3-py3-none-any.whl
  - backports-functools-lru-cache not installed
```

### Additional context

It seems that something changed in how dependency identifier is specified/removed, but I couldn't quickly narrow it down.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(carlossless): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383123
