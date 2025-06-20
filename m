From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Fri, 20 Jun 2025 15:21:44 +0000
Message-ID: <418230.c2992022899@nixpkgs.nixlore.dev>
In-Reply-To: <418230@nixpkgs.nixlore.dev>
References: <418230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418230#issuecomment-2992022899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418230`
Commit: `493f11a0b0e8f926dc65f70354ea3ce89c1a62e3`

---
### `x86_64-linux`

  :x: 30 packages failed to build:

- autotools-language-server
- autotools-language-server.dist
- cmake-language-server
- cmake-language-server.dist
- nginx-language-server
- nginx-language-server.dist
- python312Packages.jedi-language-server
- python312Packages.jedi-language-server.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python312Packages.pytest-lsp
- python312Packages.pytest-lsp.dist
- python312Packages.ufmt
- python312Packages.ufmt.dist
- python313Packages.jedi-language-server
- python313Packages.jedi-language-server.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.pytest-lsp
- python313Packages.pytest-lsp.dist
- ufmt (python313Packages.ufmt)
- ufmt.dist (python313Packages.ufmt.dist)
- systemd-language-server
- systemd-language-server.dist
- vectorcode
- vectorcode.dist
- vimPlugins.YouCompleteMe
- vimPlugins.vectorcode-nvim
- vscode-extensions.ms-python.python
- ycmd

  :white_check_mark: 22 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.lsp-tree-sitter
- python312Packages.lsp-tree-sitter.dist
- python312Packages.lsprotocol
- python312Packages.lsprotocol.dist
- python312Packages.pygls
- python312Packages.pygls.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python313Packages.lsp-tree-sitter
- python313Packages.lsp-tree-sitter.dist
- python313Packages.lsprotocol
- python313Packages.lsprotocol.dist
- python313Packages.pygls
- python313Packages.pygls.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- textlsp
- textlsp.dist

---

Error logs: `x86_64-linux`

autotools-language-server
<pre>    def get_path(self) -> str:
        r"""Get path.

        :rtype: str
        """
        if self.path is None:
>           raise TypeError
E           TypeError

/nix/store/n4a913519ly5az3cpc5z5h12k31dgn4v-python3.13-lsp-tree-sitter-0.0.17/lib/python3.13/site-packages/lsp_tree_sitter/__init__.py:131: TypeError
=============================== warnings summary ===============================
../../nix/store/n4a913519ly5az3cpc5z5h12k31dgn4v-python3.13-lsp-tree-sitter-0.0.17/lib/python3.13/site-packages/lsp_tree_sitter/finders.py:11
../../nix/store/n4a913519ly5az3cpc5z5h12k31dgn4v-python3.13-lsp-tree-sitter-0.0.17/lib/python3.13/site-packages/lsp_tree_sitter/finders.py:11
  /nix/store/n4a913519ly5az3cpc5z5h12k31dgn4v-python3.13-lsp-tree-sitter-0.0.17/lib/python3.13/site-packages/lsp_tree_sitter/finders.py:11: DeprecationWarning: Importing Validator directly from the jsonschema package is deprecated and will become an ImportError. Import it from jsonschema.protocols instead.
    from jsonschema import Validator

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_utils.py::Test::test_check - TypeError
=================== 1 failed, 2 passed, 2 warnings in 0.46s ====================</pre>

cmake-language-server
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cmake_language_server
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/conftest.py:10: in <module>
    from pygls.server import LanguageServer
E   ImportError: cannot import name 'LanguageServer' from 'pygls.server' (/nix/store/1161j8l0kl8i2rpndci705qksdy2ppqd-python3.13-pygls-2.0.0a4/lib/python3.13/site-packages/pygls/server.py)</pre>

nginx-language-server
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built nginx_language_server-0.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/nginx_language_server-0.9.0...OK
Repacking wheel as ./nginx_language_server-0.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nginx_language_server-0.9.0-py3-none-any.whl
  - pygls<2.0.0,>=1.3.1 not satisfied by version 2.0.0a4</pre>

python312Packages.jedi-language-server
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jedi_language_server-0.45.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jedi_language_server-0.45.1-py3-none-any.whl
  - pygls<2.0.0,>=1.1.0 not satisfied by version 2.0.0a4</pre>

python312Packages.pytest-lsp
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pytest_lsp
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/gslvhb5pdqiq9s36f7z3s84fb8drn6vx-python3.12-pytest-lsp-0.4.3/lib/python3.12/site-packages/pytest_lsp/__init__.py", line 1, in <module>
    from .checks import LspSpecificationWarning
  File "/nix/store/gslvhb5pdqiq9s36f7z3s84fb8drn6vx-python3.12-pytest-lsp-0.4.3/lib/python3.12/site-packages/pytest_lsp/checks.py", line 264, in <module>
    params: types.WorkspaceConfigurationParams,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'lsprotocol.types' has no attribute 'WorkspaceConfigurationParams'</pre>

python312Packages.ufmt
<pre>    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/unittest/mock.py", line 1375, in decoration_helper
    arg = exit_stack.enter_context(patching)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/contextlib.py", line 526, in enter_context
    result = _enter(cm)
             ^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/unittest/mock.py", line 1451, in __enter__
    self.target = self.getter()
                  ^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/pkgutil.py", line 528, in resolve_name
    result = getattr(result, p)
             ^^^^^^^^^^^^^^^^^^
AttributeError: module 'ufmt' has no attribute 'lsp'

----------------------------------------------------------------------
Ran 28 tests in 1.424s

FAILED (errors=1)</pre>

python313Packages.pytest-lsp
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/w4wxn2iih77m1yamsqw5y2xfpvbi0kdi-python3.13-pytest-lsp-0.4.3/lib/python3.13/site-packages/pytest_lsp/__init__.py", line 1, in <module>
    from .checks import LspSpecificationWarning
  File "/nix/store/w4wxn2iih77m1yamsqw5y2xfpvbi0kdi-python3.13-pytest-lsp-0.4.3/lib/python3.13/site-packages/pytest_lsp/checks.py", line 264, in <module>
    params: types.WorkspaceConfigurationParams,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'lsprotocol.types' has no attribute 'WorkspaceConfigurationParams'</pre>

ufmt
<pre>                                ^^^^^
                                keywargs) as (newargs, newkeywargs):
                                ^^^^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/unittest/mock.py", line 1405, in decoration_helper
    arg = exit_stack.enter_context(patching)
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/contextlib.py", line 530, in enter_context
    result = _enter(cm)
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/unittest/mock.py", line 1481, in __enter__
    self.target = self.getter()
                  ~~~~~~~~~~~^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/pkgutil.py", line 528, in resolve_name
    result = getattr(result, p)
AttributeError: module 'ufmt' has no attribute 'lsp'

----------------------------------------------------------------------
Ran 28 tests in 1.775s

FAILED (errors=1)</pre>

systemd-language-server
<pre>@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built systemd_language_server-0.3.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for systemd_language_server-0.3.5-py3-none-any.whl
  - pygls<2.0,>=1.3 not satisfied by version 2.0.0a4</pre>

vectorcode
<pre>  /build/source/tests/test_mcp.py:126: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/test_mcp.py:149
  /build/source/tests/test_mcp.py:149: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/test_mcp.py:171
  /build/source/tests/test_mcp.py:171: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/test_mcp.py:194
  /build/source/tests/test_mcp.py:194: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 5 deselected, 134 warnings, 1 error in 2.15s =================</pre>
