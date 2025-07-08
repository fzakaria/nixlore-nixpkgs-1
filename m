From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-lsp-server: 1.12.2 -> 1.13.0
Date: Tue, 08 Jul 2025 21:29:50 +0000
Message-ID: <423602.c3050350505@nixpkgs.nixlore.dev>
In-Reply-To: <423602@nixpkgs.nixlore.dev>
References: <423602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423602#issuecomment-3050350505
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423602`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16154666015

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python312Packages.spyder
- python312Packages.spyder.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)

  :white_check_mark: 18 packages built:

- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist

---

Error logs: `x86_64-linux`

python312Packages.python-lsp-server
<pre>ValueError: I/O operation on closed file.
Call stack:
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/threading.py", line 1032, in _bootstrap
    self._bootstrap_inner()
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
    self.run()
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/threading.py", line 1433, in run
    self.function(*self.args, **self.kwargs)
  File "/build/source/pylsp/_utils.py", line 45, in run
    return func(*args, **kwargs)
  File "/build/source/pylsp/python_lsp.py", line 457, in lint
    self._lint_text_document(
  File "/build/source/pylsp/python_lsp.py", line 466, in _lint_text_document
    workspace.publish_diagnostics(
  File "/build/source/pylsp/workspace.py", line 190, in publish_diagnostics
    self._endpoint.notify(
  File "/nix/store/m0xnd7day8j0ckayjvdr3g2jsk3j70ix-python3.12-python-lsp-jsonrpc-1.1.2/lib/python3.12/site-packages/pylsp_jsonrpc/endpoint.py", line 50, in notify
    log.debug('Sending notification: %s %s', method, params)
Message: 'Sending notification: %s %s'
Arguments: ('textDocument/publishDiagnostics', {'uri': 'file:///build/pytest-of-nixbld/pytest-0/test_multiple_workspaces0/workspace2/file1.py', 'diagnostics': [{'source': 'pyflakes', 'range': {'start': {'line': 0, 'character': 0}, 'end': {'line': 0, 'character': 10}}, 'message': "'sys' imported but unused", 'severity': 2}, {'source': 'pycodestyle', 'range': {'start': {'line': 0, 'character': 10}, 'end': {'line': 0, 'character': 10}}, 'message': 'W292 no newline at end of file', 'code': 'W292', 'severity': 2}], 'version': 1})</pre>

spyder
<pre>adding 'spyder-6.1.0a2.dist-info/licenses/LICENSE.txt'
adding 'spyder-6.1.0a2.dist-info/licenses/NOTICE.txt'
adding 'spyder-6.1.0a2.dist-info/METADATA'
adding 'spyder-6.1.0a2.dist-info/WHEEL'
adding 'spyder-6.1.0a2.dist-info/entry_points.txt'
adding 'spyder-6.1.0a2.dist-info/top_level.txt'
adding 'spyder-6.1.0a2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built spyder-6.1.0a2-py3-none-any.whl
Finished creating a wheel...
/build/spyder-6.1.0a2/dist /build/spyder-6.1.0a2
Unpacking to: unpacked/spyder-6.1.0a2...OK
Repacking wheel as ./spyder-6.1.0a2-py3-none-any.whl...OK
/build/spyder-6.1.0a2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spyder-6.1.0a2-py3-none-any.whl
  - python-lsp-server<1.13.0,>=1.12.2 not satisfied by version 1.13.0</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.spyder
- python312Packages.spyder.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)

  :white_check_mark: 36 packages built:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist

---

Error logs: `aarch64-linux`

python312Packages.spyder
<pre>adding 'spyder-6.1.0a2.dist-info/licenses/LICENSE.txt'
adding 'spyder-6.1.0a2.dist-info/licenses/NOTICE.txt'
adding 'spyder-6.1.0a2.dist-info/METADATA'
adding 'spyder-6.1.0a2.dist-info/WHEEL'
adding 'spyder-6.1.0a2.dist-info/entry_points.txt'
adding 'spyder-6.1.0a2.dist-info/top_level.txt'
adding 'spyder-6.1.0a2.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built spyder-6.1.0a2-py3-none-any.whl
Finished creating a wheel...
/build/spyder-6.1.0a2/dist /build/spyder-6.1.0a2
Unpacking to: unpacked/spyder-6.1.0a2...OK
Repacking wheel as ./spyder-6.1.0a2-py3-none-any.whl...OK
/build/spyder-6.1.0a2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spyder-6.1.0a2-py3-none-any.whl
  - python-lsp-server<1.13.0,>=1.12.2 not satisfied by version 1.13.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 36 packages failed to build:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist

---

Error logs: `x86_64-darwin`

python312Packages.python-lsp-server
<pre>    __import__(mod_name)

test/plugins/test_completion.py::test_rope_completion
  /nix/store/b84nxjd7wp2mcihm9gvihv9plci8s47z-python3.12-rope-1.13.0/lib/python3.12/site-packages/rope/base/libutils.py:35: DeprecationWarning: relative is deprecated
    return relative(project.address, path)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
- generated xml file: /nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pytest.xml -
===Flaky Test Report===

test_not_exit_without_check_parent_process_flag passed 1 out of the required 1 times. Success!
test_missing_message passed 1 out of the required 1 times. Success!
test_debounce passed 1 out of the required 1 times. Success!
test_debounce_keyed_by passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED test/plugins/test_autoimport.py::test_autoimport_code_actions_and_completions_for_notebook_document - TimeoutError
ERROR test/test_python_lsp.py::test_concurrent_ws_requests - RuntimeError: Server didn’t start listening on port 5102 in time.
= 1 failed, 193 passed, 9 skipped, 1 deselected, 10 warnings, 1 error in 127.37s (0:02:07) =</pre>

python313Packages.python-lsp-server
<pre>    datetime.utcnow().isoformat(),

test/plugins/test_completion.py::test_rope_completion
  /nix/store/0q2wjc7k8gykpx0picwfpspm2gpzpax1-python3.13-rope-1.13.0/lib/python3.13/site-packages/rope/base/libutils.py:35: DeprecationWarning: relative is deprecated
    return relative(project.address, path)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
- generated xml file: /nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/pytest.xml -
===Flaky Test Report===

test_not_exit_without_check_parent_process_flag passed 1 out of the required 1 times. Success!
test_missing_message passed 1 out of the required 1 times. Success!
test_debounce passed 1 out of the required 1 times. Success!
test_debounce_keyed_by passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED test/plugins/test_autoimport.py::test_autoimport_code_actions_and_completions_for_notebook_document - TimeoutError
ERROR test/test_python_lsp.py::test_concurrent_ws_requests - RuntimeError: Server didn’t start listening on port 5102 in time.
= 1 failed, 193 passed, 9 skipped, 1 deselected, 9 warnings, 1 error in 124.00s (0:02:03) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 36 packages failed to build:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist

---

Error logs: `aarch64-darwin`

python312Packages.python-lsp-server
<pre>ValueError: I/O operation on closed file.
Call stack:
  File "/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/threading.py", line 1032, in _bootstrap
    self._bootstrap_inner()
  File "/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
    self.run()
  File "/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/threading.py", line 1433, in run
    self.function(*self.args, **self.kwargs)
  File "/nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pylsp/_utils.py", line 45, in run
    return func(*args, **kwargs)
  File "/nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pylsp/python_lsp.py", line 457, in lint
    self._lint_text_document(
  File "/nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pylsp/python_lsp.py", line 466, in _lint_text_document
    workspace.publish_diagnostics(
  File "/nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pylsp/workspace.py", line 190, in publish_diagnostics
    self._endpoint.notify(
  File "/nix/store/dcycpx1flmrc4ms9h11bam992pv62xad-python3.12-python-lsp-jsonrpc-1.1.2/lib/python3.12/site-packages/pylsp_jsonrpc/endpoint.py", line 50, in notify
    log.debug('Sending notification: %s %s', method, params)
Message: 'Sending notification: %s %s'
Arguments: ('textDocument/publishDiagnostics', {'uri': 'file:///nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/pytest-of-_nixbld2/pytest-0/test_multiple_workspaces0/workspace2/file1.py', 'diagnostics': [{'source': 'pyflakes', 'range': {'start': {'line': 0, 'character': 0}, 'end': {'line': 0, 'character': 10}}, 'message': "'sys' imported but unused", 'severity': 2}, {'source': 'pycodestyle', 'range': {'start': {'line': 0, 'character': 10}, 'end': {'line': 0, 'character': 10}}, 'message': 'W292 no newline at end of file', 'code': 'W292', 'severity': 2}], 'version': 1})</pre>

python313Packages.python-lsp-server
<pre>ValueError: I/O operation on closed file.
Call stack:
  File "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/threading.py", line 1014, in _bootstrap
    self._bootstrap_inner()
  File "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/threading.py", line 1043, in _bootstrap_inner
    self.run()
  File "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/threading.py", line 1344, in run
    self.function(*self.args, **self.kwargs)
  File "/nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/pylsp/_utils.py", line 45, in run
    return func(*args, **kwargs)
  File "/nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/pylsp/python_lsp.py", line 457, in lint
    self._lint_text_document(
  File "/nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/pylsp/python_lsp.py", line 466, in _lint_text_document
    workspace.publish_diagnostics(
  File "/nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/pylsp/workspace.py", line 190, in publish_diagnostics
    self._endpoint.notify(
  File "/nix/store/ankirg7v924v2lkb9gykkng5nhqiy5yk-python3.13-python-lsp-jsonrpc-1.1.2/lib/python3.13/site-packages/pylsp_jsonrpc/endpoint.py", line 50, in notify
    log.debug('Sending notification: %s %s', method, params)
Message: 'Sending notification: %s %s'
Arguments: ('textDocument/publishDiagnostics', {'uri': 'file:///nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/pytest-of-_nixbld1/pytest-0/test_multiple_workspaces0/workspace2/file1.py', 'diagnostics': [{'source': 'pyflakes', 'range': {'start': {'line': 0, 'character': 0}, 'end': {'line': 0, 'character': 10}}, 'message': "'sys' imported but unused", 'severity': 2}, {'source': 'pycodestyle', 'range': {'start': {'line': 0, 'character': 10}, 'end': {'line': 0, 'character': 10}}, 'message': 'W292 no newline at end of file', 'code': 'W292', 'severity': 2}], 'version': 1})</pre>
