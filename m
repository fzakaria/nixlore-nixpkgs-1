From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ratarmount
Date: Sun, 27 Apr 2025 07:19:47 +0000
Message-ID: <402221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402221
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

(I'm actually a bit confused about this, might be 24.11. I'm running Nixos unstable, but I'm not sure what nix run uses. See `nix flake metadata nixpkgs` below).

### Steps to reproduce
```
nix run nixpkgs#ratarmount -- --version
```
I'm using Nixos on ARM on Orbstack. I also get this problem if I add `ratarmount` to my `configuration.nix` (which uses the Nixos unstable channel).

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package. (I think it's in an infinite loop)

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
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ffk0rk0i3gkpv1j60jcmzqb61rcx4q85-rapidgzip-0.14.3.tar.gz
source root is rapidgzip-0.14.3
setting SOURCE_DATE_EPOCH to timestamp 1728935752 of file "rapidgzip-0.14.3/setup.cfg"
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
[1m* Getting build dependencies for wheel...[0m

Rapidgzip build options:
Final rapidgzip build configuration:
  isal: disable
  zlib: enable
  rpmalloc: enable
  cxxopts: enable
[1/1] Cythonizing rapidgzip.pyx
/nix/store/qy4l2ksyw356kngyax7vqfh820jcghyr-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/qy4l2ksyw356kngyax7vqfh820jcghyr-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/config/_apply_pyprojecttoml.py:55: SetuptoolsDeprecationWarning: 'tool.setuptools.license-files' is deprecated in favor of 'project.license-files' (available on setuptools>=77.0.0).
!!

        ********************************************************************************

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license-files for details.
        ********************************************************************************

!!
  _apply_tool_table(dist, config, filename)
/nix/store/qy4l2ksyw356kngyax7vqfh820jcghyr-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License
        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/qy4l2ksyw356kngyax7vqfh820jcghyr-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License
        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
writing rapidgzip.egg-info/PKG-INFO
writing dependency_links to rapidgzip.egg-info/dependency_links.txt
writing entry points to rapidgzip.egg-info/entry_points.txt
writing top-level names to rapidgzip.egg-info/top_level.txt
file rapidgzip.py (for module rapidgzip) not found
reading manifest file 'rapidgzip.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE-APACHE'
adding license file 'LICENSE-MIT'
writing manifest file 'rapidgzip.egg-info/SOURCES.txt'

[91mERROR[0m Missing dependencies:
	setuptools<72,>=61.2
```
### Additional context

Seems similar to https://github.com/NixOS/nixpkgs/issues/293196 from a year ago.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.13.7-orbstack-00283-g9d1400e7e9c6, NixOS, 25.05 (Warbler), 25.05pre789333.f771eb401a46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos-24.11, nixos-24.11-24.11, nixos-unstable"`
 - nixpkgs: `/nix/store/mbnyglmcig5bj7nsad0armxbrc89j5sa-nixos-24.11/nixos`

I also get:
```console
$ nix flake metadata nixpkgs
Resolved URL:  github:NixOS/nixpkgs/nixpkgs-unstable
Locked URL:    github:NixOS/nixpkgs/507b63021ada5fee621b6ca371c4fca9ca46f52c?narHash=sha256-jhZDfXVKdD7TSEGgzFJQvEEZ2K65UMiqW5YJ2aIqxMA%3D
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/bhiwv7346m46p0xir6wk8xiz9k5gvj76-source
Revision:      507b63021ada5fee621b6ca371c4fca9ca46f52c
Last modified: 2025-04-22 20:04:08
Fingerprint:   3c31380b4bd66cd7d0e7c72528923939a2ddfc76406dce94c828ee5ccc8685fd
```
### Notify maintainers

@mxmlnkn @mweinelt @fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402221
