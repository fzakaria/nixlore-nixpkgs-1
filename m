From: "srieger1" <srieger1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pympress
Date: Mon, 28 Apr 2025 12:22:56 +0000
Message-ID: <402528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402528
X-GitHub-Login: srieger1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

When updating pympress package, it throws an error during build. Was working fine up to some weeks ago.

It seams like the option "use-fuzzy" in GettextBuildCatalog is not recognized anymore in setup.cfg.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/riff10j62vs558ilvfnhh69fafvg8w3j-pympress-1.8.5.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing setuptoolsBuildPhase
       > setup.py build flags: ''
       > Using setuptools.setup():
       > /nix/store/p3vr4841n1cp0anjj3jgpn5gyrrwjpy2-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
       > !!
       >
       >         ********************************************************************************
       >         Please consider removing the following classifiers in favor of a SPDX license expression:
       >
       >         License :: OSI Approved :: GNU General Public License v2 or later (GPLv2+)
       >
       >         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
       >         ********************************************************************************
       >
       > !!
       >   self._finalize_license_expression()
       > running bdist_wheel
       > running build
       > running build_py
       > running compile_catalog
       > error: error in setup.cfg: command 'GettextBuildCatalog' has no such option 'use-fuzzy'
       For full logs, run:
         nix log /nix/store/riff10j62vs558ilvfnhh69fafvg8w3j-pympress-1.8.5.drv
error: 1 dependencies of derivation '/nix/store/3wbryx44s16paf879g4rpj0rg583567s-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s6smz2c4nnixj2v7851r98g14xhdnnzd-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/49fqq28dnwb6kgmshycpprwdafiqmnb1-nixos-system-caladan-25.05.20250424.f771eb4.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`

### Notify maintainers

@tbenst 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402528
