From: "xamino" <xamino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Mealie_2.2.0_doesn't_install_due_to_recipe_scraper_failing_to_b?= =?utf-8?q?uild_=E2=80=93_missing_dependency_isodate=3F?=
Date: Mon, 09 Dec 2024 17:10:00 +0000
Message-ID: <363645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363645
X-GitHub-Login: xamino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Python package recipe scrapers 15.3.2 fails to build for Mealie 2.2.0.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Fetch flake updates
2. Attempt to build new version

## Expected behavior

Upgrade to Mealie 2.2.0 with recipe scraper should successfully install.

## Additional context

The system is running the **unstable** channel utilizing flakes.

Exact name: `python3.12-recipe-scrapers-15.3.2`

Suggested output of command `nix log /nix/store/0inq7k5077vml26x5hv59rfidj20f0yq-python3.12-recipe-scrapers-15.3.2.drv`:

Output
```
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
unpacking source archive /nix/store/rg7bamc2bzjlyp70iprjza2wn0ps3kgh-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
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
running egg_info
creating recipe_scrapers.egg-info
writing recipe_scrapers.egg-info/PKG-INFO
writing dependency_links to recipe_scrapers.egg-info/dependency_links.txt
writing requirements to recipe_scrapers.egg-info/requires.txt
writing top-level names to recipe_scrapers.egg-info/top_level.txt
writing manifest file 'recipe_scrapers.egg-info/SOURCES.txt'
reading manifest file 'recipe_scrapers.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'recipe_scrapers.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
running bdist_wheel
running build
running build_py
creating build/lib/recipe_scrapers
copying recipe_scrapers/alittlebityummy.py -> build/lib/recipe_scrapers

<SNIP: too long for issue>

adding 'recipe_scrapers-15.3.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mrecipe_scrapers-15.3.2-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for recipe_scrapers-15.3.2-py3-none-any.whl
  - isodate not installed
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241201.ac35b10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source`
```
## Notify maintainers

Mealie: @litchipi @anoa
Recipe scraper: Cannot find, I therefore assume it is part of the Mealie package?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363645
