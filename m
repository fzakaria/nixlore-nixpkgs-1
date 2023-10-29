From: "glennpratt" <glennpratt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [pulumi-language-python] Add libstdc++.so.6
Date: Sun, 29 Oct 2023 22:26:36 +0000
Message-ID: <264248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264248
X-GitHub-Login: glennpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/code/bootstrap/venv/lib/python3.11/site-packages/pulumi/__init__.py", line 33, in <module>
    from .config import (
  File "/code/bootstrap/venv/lib/python3.11/site-packages/pulumi/config.py", line 22, in <module>
    from . import log
  File "/code/bootstrap/venv/lib/python3.11/site-packages/pulumi/log.py", line 22, in <module>
    from .runtime.settings import get_engine
  File "/code/bootstrap/venv/lib/python3.11/site-packages/pulumi/runtime/__init__.py", line 29, in <module>
    from .mocks import (
  File "/code/bootstrap/venv/lib/python3.11/site-packages/pulumi/runtime/mocks.py", line 23, in <module>
    from . import rpc, rpc_manager
  File "/code/bootstrap/venv/lib/python3.11/site-packages/pulumi/runtime/rpc.py", line 41, in <module>
    from . import known_types, settings
  File "/code/bootstrap/venv/lib/python3.11/site-packages/pulumi/runtime/settings.py", line 25, in <module>
    import grpc
  File "/code/bootstrap/venv/lib/python3.11/site-packages/grpc/__init__.py", line 22, in <module>
    from grpc import _compression
  File "/code/bootstrap/venv/lib/python3.11/site-packages/grpc/_compression.py", line 20, in <module>
    from grpc._cython import cygrpc
ImportError: libstdc++.so.6: cannot open shared object file: No such file or directory
```
## Description of changes

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264248
base-commit: 19b031cbd5cd1a31967f9d8b29a5cddfe50eb64d
