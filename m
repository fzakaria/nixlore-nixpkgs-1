From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Tue, 06 Feb 2024 17:00:25 +0000
Message-ID: <286763.rc1480252929@nixpkgs.nixlore.dev>
In-Reply-To: <286763.rc1480178321@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.rc1480178321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1480252929
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

I think just the import of triton fails?
After rewriting xformers from using triton-with-cuda to just triton (And some other xformers changes, unrelated to triton), it fails with
```
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/xformers/ops/common.py", line 176, in _has_a_version_of_triton
    import triton  # noqa: F401
    ^^^^^^^^^^^^^
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/__init__.py", line 20, in <module>
    from .compiler import compile, CompilationError
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/compiler/__init__.py", line 1, in <module>
    from .compiler import CompiledKernel, compile, instance_descriptor
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/compiler/compiler.py", line 27, in <module>
    from .code_generator import ast_to_ttir
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/compiler/code_generator.py", line 8, in <module>
    from .. import language
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/language/__init__.py", line 4, in <module>
    from . import math
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/language/math.py", line 4, in <module>
    from . import core
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/language/core.py", line 1375, in <module>
    @jit
     ^^^
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/runtime/jit.py", line 542, in jit
    return decorator(fn)
           ^^^^^^^^^^^^^
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/runtime/jit.py", line 534, in decorator
    return JITFunction(
           ^^^^^^^^^^^^
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/runtime/jit.py", line 433, in __init__
    self.run = self._make_launcher()
               ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/runtime/jit.py", line 388, in _make_launcher
    scope = {"version_key": version_key(),
                            ^^^^^^^^^^^^^
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/runtime/jit.py", line 120, in version_key
    ptxas = path_to_ptxas()[0]
            ^^^^^^^^^^^^^^^
  File "/nix/store/ahhygl4lx91d6ipy7zrf251hcl8dn6a0-python3-3.11.7-env/lib/python3.11/site-packages/triton/common/backend.py", line 119, in path_to_ptxas
    raise RuntimeError("Cannot find ptxas")
RuntimeError: Cannot find ptxas
```
It can successfully use ROCm after version retrival is removed.
