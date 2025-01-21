From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.litellm since 252bfe3
Date: Tue, 21 Jan 2025 10:26:40 +0000
Message-ID: <375491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375491
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```
nix build github:NixOS/nixpkgs/252bfe3a84fc10d154371527e8d92d7ecfe30d16#python3Packages.litellm
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/286309388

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
unpacking source archive /nix/store/1w6iyns7j8s4v3hllm6cf30gkxq8a4md-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/ui/requirements.txt"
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
Traceback (most recent call last):
  File "/nix/store/dvgb0gid1pqasprfx7rnqry4w1q8l6x3-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
    ~~~~^^
  File "/nix/store/dvgb0gid1pqasprfx7rnqry4w1q8l6x3-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dvgb0gid1pqasprfx7rnqry4w1q8l6x3-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        wheel_directory, config_settings, metadata_directory
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/yhc0wr44b9d7lwyn6bcshnfmzw9dilq8-python3.13-poetry-core-2.0.0/lib/python3.13/site-packages/poetry/core/masonry/api.py", line 58, in build_wheel
    return WheelBuilder.make_in(
           ~~~~~~~~~~~~~~~~~~~~^
        poetry, Path(wheel_directory), metadata_directory=metadata_path
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/yhc0wr44b9d7lwyn6bcshnfmzw9dilq8-python3.13-poetry-core-2.0.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py", line 84, in make_in
    wb = WheelBuilder(
        poetry,
    ...<3 lines>...
        metadata_directory=metadata_directory,
    )
  File "/nix/store/yhc0wr44b9d7lwyn6bcshnfmzw9dilq8-python3.13-poetry-core-2.0.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py", line 65, in __init__
    super().__init__(poetry, executable=executable)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yhc0wr44b9d7lwyn6bcshnfmzw9dilq8-python3.13-poetry-core-2.0.0/lib/python3.13/site-packages/poetry/core/masonry/builders/builder.py", line 43, in __init__
    self._meta = Metadata.from_package(self._package)
                 ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/yhc0wr44b9d7lwyn6bcshnfmzw9dilq8-python3.13-poetry-core-2.0.0/lib/python3.13/site-packages/poetry/core/masonry/metadata.py", line 112, in from_package
    if name == "repository" and url == package.urls["Repository"]:
                                       ~~~~~~~~~~~~^^^^^^^^^^^^^^
KeyError: 'Repository'

ERROR Backend subprocess exited when trying to invoke build_wheel
```
### Additional context

I narrowed down the breakage to this commit hash (https://github.com/NixOS/nixpkgs/commit/252bfe3a84fc10d154371527e8d92d7ecfe30d16)

The previous commit (https://github.com/NixOS/nixpkgs/commit/aee5b623e0121a1899ea24b5246c2bd184c6273f) builds.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20241101_2e5759e3`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`

### Notify maintainers

@happysalada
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
GitHub: https://github.com/NixOS/nixpkgs/issues/375491
