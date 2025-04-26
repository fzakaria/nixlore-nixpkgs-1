From: "jeanlucthumm" <jeanlucthumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.spacy: Broken compilation
Date: Sat, 26 Apr 2025 18:19:57 +0000
Message-ID: <402089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402089
X-GitHub-Login: jeanlucthumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`spacy` is currently marked as broken which is affecting a popular package `aider-chat-full`.

I checked the [spacy repo](https://github.com/explosion/spaCy) and it looks like their CI is working, and there seems to be no issues with Python 3.12. The only thing I could find is this:

https://github.com/explosion/spaCy/issues/13658

But that relates to Python 3.13, and one user is reporting that downgrading to 3.12 actually works.

I'm wondering if upgrading the package might resolve the issue, not sure how to do that though (new to nixpkgs).

Here's the full error:
```sh
[10/46] Cythonizing spacy/ml/parser_model.pyx

Error compiling Cython file:
------------------------------------------------------------
...
cimport numpy as np
from libc.math cimport exp
from libc.stdlib cimport calloc, free, realloc
from libc.string cimport memcpy, memset
from thinc.backends.cblas cimport saxpy, sgemm
from thinc.backends.linalg cimport Vec, VecVec
^
------------------------------------------------------------

spacy/ml/parser_model.pyx:8:0: 'thinc/backends/linalg.pxd' not found

Error compiling Cython file:
------------------------------------------------------------
...
cimport numpy as np
from libc.math cimport exp
from libc.stdlib cimport calloc, free, realloc
from libc.string cimport memcpy, memset
from thinc.backends.cblas cimport saxpy, sgemm
from thinc.backends.linalg cimport Vec, VecVec
^
------------------------------------------------------------

spacy/ml/parser_model.pyx:8:0: 'thinc/backends/linalg/Vec.pxd' not found

Error compiling Cython file:
------------------------------------------------------------
...
cimport numpy as np
from libc.math cimport exp
from libc.stdlib cimport calloc, free, realloc
from libc.string cimport memcpy, memset
from thinc.backends.cblas cimport saxpy, sgemm
from thinc.backends.linalg cimport Vec, VecVec
^
------------------------------------------------------------

spacy/ml/parser_model.pyx:8:0: 'thinc/backends/linalg/VecVec.pxd' not found

Error compiling Cython file:
------------------------------------------------------------
...
            W.feat_bias, 1.,
            n.hiddens * n.pieces
        )
        for j in range(n.hiddens):
            index = i * n.hiddens * n.pieces + j * n.pieces
            which = Vec.arg_max(&A.unmaxed[index], n.pieces)
                      ^
------------------------------------------------------------

spacy/ml/parser_model.pyx:126:23: cimported module has no attribute 'arg_max'

Error compiling Cython file:
------------------------------------------------------------
...
            W.feat_bias, 1.,
            n.hiddens * n.pieces
        )
        for j in range(n.hiddens):
            index = i * n.hiddens * n.pieces + j * n.pieces
            which = Vec.arg_max(&A.unmaxed[index], n.pieces)
                      ^
------------------------------------------------------------

spacy/ml/parser_model.pyx:126:23: Compiler crash in AnalyseExpressionsTransform

ModuleNode.body = StatListNode(parser_model.pyx:3:0)
StatListNode.stats[18] = StatListNode(parser_model.pyx:101:5)
StatListNode.stats[0] = CFuncDefNode(parser_model.pyx:101:5,
...skipping...
------------------------------------------------------------
...
cimport numpy as np
from libc.math cimport exp
from libc.stdlib cimport calloc, free, realloc
from libc.string cimport memcpy, memset
from thinc.backends.cblas cimport saxpy, sgemm
from thinc.backends.linalg cimport Vec, VecVec
^
------------------------------------------------------------

spacy/ml/parser_model.pyx:8:0: 'thinc/backends/linalg.pxd' not found

Error compiling Cython file:
------------------------------------------------------------
...
cimport numpy as np
from libc.math cimport exp
from libc.stdlib cimport calloc, free, realloc
from libc.string cimport memcpy, memset
from thinc.backends.cblas cimport saxpy, sgemm
from thinc.backends.linalg cimport Vec, VecVec
^
------------------------------------------------------------

spacy/ml/parser_model.pyx:8:0: 'thinc/backends/linalg/Vec.pxd' not found

Error compiling Cython file:
------------------------------------------------------------
...
cimport numpy as np
from libc.math cimport exp
from libc.stdlib cimport calloc, free, realloc
from libc.string cimport memcpy, memset
from thinc.backends.cblas cimport saxpy, sgemm
from thinc.backends.linalg cimport Vec, VecVec
^
------------------------------------------------------------

spacy/ml/parser_model.pyx:8:0: 'thinc/backends/linalg/VecVec.pxd' not found

Error compiling Cython file:
------------------------------------------------------------
...
            W.feat_bias, 1.,
            n.hiddens * n.pieces
        )
        for j in range(n.hiddens):
            index = i * n.hiddens * n.pieces + j * n.pieces
            which = Vec.arg_max(&A.unmaxed[index], n.pieces)
                      ^
------------------------------------------------------------

spacy/ml/parser_model.pyx:126:23: cimported module has no attribute 'arg_max'

Error compiling Cython file:
------------------------------------------------------------
...
            W.feat_bias, 1.,
            n.hiddens * n.pieces
        )
        for j in range(n.hiddens):
            index = i * n.hiddens * n.pieces + j * n.pieces
            which = Vec.arg_max(&A.unmaxed[index], n.pieces)
                      ^
------------------------------------------------------------

spacy/ml/parser_model.pyx:126:23: Compiler crash in AnalyseExpressionsTransform

ModuleNode.body = StatListNode(parser_model.pyx:3:0)
StatListNode.stats[18] = StatListNode(parser_model.pyx:101:5)
StatListNode.stats[0] = CFuncDefNode(parser_model.pyx:101:5,
    args = [...]/5,
    modifiers = [...]/0,
    visibility = 'private')
File 'ExprNodes.py', line 5369, in infer_type: SimpleCallNode(parser_model.pyx:126:31,
    result_is_used = True,
    use_managed_ref = True)
File 'ExprNodes.py', line 6852, in infer_type: AttributeNode(parser_model.pyx:126:23,
    attribute = 'arg_max',
    is_attribute = 1,
    needs_none_check = True,
    result_is_used = True,
    use_managed_ref = True)

Compiler crash traceback from this point on:
  File "/nix/store/d1x0nvsqw7zdsmzq9armabpm60j16fr3-python3.12-cython-0.29.37.1/lib/python3.12/site-packages/Cython/Compiler/ExprNodes.py", line 6852, in infer_type
    if node.entry.type and node.entry.type.is_cfunction:
       ^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'type'
Traceback (most recent call last):
  File "/nix/store/j78accvnvf1v7xl2m845y1n373amcmdl-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
  File "/nix/store/j78accvnvf1v7xl2m845y1n373amcmdl-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j78accvnvf1v7xl2m845y1n373amcmdl-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p3vr4841n1cp0anjj3jgpn5gyrrwjpy2-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 334, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p3vr4841n1cp0anjj3jgpn5gyrrwjpy2-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 304, in _get_build_requires
    self.run_setup()
  File "/nix/store/p3vr4841n1cp0anjj3jgpn5gyrrwjpy2-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 320, in run_setup
    exec(code, locals())
  File "<string>", line 221, in <module>
  File "<string>", line 208, in setup_package
  File "/nix/store/d1x0nvsqw7zdsmzq9armabpm60j16fr3-python3.12-cython-0.29.37.1/lib/python3.12/site-packages/Cython/Build/Dependencies.py", line 1115, in cythonize
    cythonize_one(*args)
  File "/nix/store/d1x0nvsqw7zdsmzq9armabpm60j16fr3-python3.12-cython-0.29.37.1/lib/python3.12/site-packages/Cython/Build/Dependencies.py", line 1238, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: spacy/ml/parser_model.pyx

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel"
```
### Steps to reproduce

`NIXPKGS_ALLOW_BROKEN=1 nix-shell -p python312Packages.spacy`

Fails with the error above.

### Expected behaviour

No failure.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3, NixOS, 25.05 (Warbler), 25.05.20250423.8a2f738`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402089
