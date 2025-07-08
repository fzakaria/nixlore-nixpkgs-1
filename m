From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-lsp-server: 1.12.2 -> 1.13.0
Date: Tue, 08 Jul 2025 22:15:31 +0000
Message-ID: <423602.c3050435938@nixpkgs.nixlore.dev>
In-Reply-To: <423602@nixpkgs.nixlore.dev>
References: <423602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423602#issuecomment-3050435938
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423602`
Commit: `bb4fdde4f68dc2505ebe2c0d1cae2b191758ff50`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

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

  :white_check_mark: 20 packages built:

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
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)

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
