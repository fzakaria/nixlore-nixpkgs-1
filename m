From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.torch
Date: Fri, 09 May 2025 12:40:08 +0000
Message-ID: <405559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405559
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Unable to build pytorch with ROCM support:

```shell
$ nix-shell -p 'python312Packages.torch.override {rocmSupport = true;}'
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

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
unpacking source archive /nix/store/40fdmiibkh8fy6s63akp0w2326a2aipn-pytorch
source root is pytorch
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "pytorch/version.txt"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/sgaqw0lkgq66jiw9p3yxxymjix5nia27-clang19-template-warning.patch
patching file third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h
applying patch /nix/store/16sjpgqcc3wlyipcv2lgnm3pym6hs7jx-xnnpack-bfloat16.patch
patching file third_party/XNNPACK/src/reference/unary-elementwise.cc
applying patch /nix/store/p0nk4jl5f6il4xgjbwsr9g58m7pvs084-pytorch-pr-108847.patch
patching file cmake/Dependencies.cmake
Hunk #1 succeeded at 1605 (offset -274 lines).
Hunk #2 succeeded at 1613 (offset -274 lines).
substituteStream() in derivation python3.12-torch-2.6.0: ERROR: pattern /opt/rocm doesn't match anything in file 'third_party/kineto/libkineto/CMakeLists.txt'
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250505.3730d8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - channels(zatm8): `""`
 - nixpkgs: `/nix/store/9rc9abg9f664bjfhzfp4cb8mrwh7b5y4-source`
```

### Notify maintainers

@teh @thoughtpolice @tscholak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405559
