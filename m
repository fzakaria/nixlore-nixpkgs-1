From: "Forge36" <Forge36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.protobuf4
Date: Sun, 22 Jun 2025 03:19:42 +0000
Message-ID: <418899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418899
X-GitHub-Login: Forge36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I can run `nix-shell -I nixpkgs=channel:nixos-unstable -p python313Packages.protobuf4` and see the build error.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300065564

### Relevant log output
```console
__________ ERROR collecting google/protobuf/internal/message_test.py ___________
ImportError while importing test module '/build/source/python/google/protobuf/internal/message_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
google/protobuf/internal/message_test.py:37: in <module>
    from google.protobuf.internal import self_recursive_pb2
E   ImportError: cannot import name 'self_recursive_pb2' from 'google.protobuf.internal' (/build/source/python/google/protobuf/internal/__init__.py)
```
### Additional context

[python313Packages.protobuf4](https://search.nixos.org/packages?channel=unstable&show=python313Packages.protobuf4)

New import was added by https://github.com/protocolbuffers/protobuf/commit/17838beda2943d08b8a9d4df5b68f5f04f26d901

Given sourced commit introducing new import related to the build-error I'm reasonably certain I've found the right package. Let me know if I've missed any steps.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.123.1-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.804391.b2485d569675`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos-25.05, nixos-unstable, nixos-wsl"`
 - nixpkgs: `/nix/store/isn4amvqb1q05bmqv3cafximysqgjr4a-nixos-25.05/nixos`

### Notify maintainers

>This package has no maintainers. If you find it useful, please consider becoming a maintainer!

@cything - tagging you as this is a dependency of `pixelflasher`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/418899
