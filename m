From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonRuntimeDepsCheck fails for wheels that have missing version specifiers in METADATA
Date: Wed, 31 Jan 2024 08:51:43 +0000
Message-ID: <285234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285234
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building a `poetry2nix` package with git dependencies will fail with something like:
```
error: builder for '/nix/store/h5j3ida5jjy8k2gvrm4mcm06w09cz6y4-python3.11-smartp-0.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built smartp-0.1.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for smartp-0.1.0-py3-none-any.whl
       >   - pysmart not satisfied by version 0.1.dev313
       For full logs, run 'nix log /nix/store/h5j3ida5jjy8k2gvrm4mcm06w09cz6y4-python3.11-smartp-0.1.0.drv'.
```
This is because the generated `METADATA` file will not have any version specifier when generated from a poetry file pointing to git:
```
Metadata-Version: 2.1
Name: smartp
Version: 0.1.0
Summary: Blocking test for all SMART capable drives on the system
Author: Jasper Chan
Author-email: jasperchan515@gmail.com
Requires-Python: >=3.10,<4.0
Classifier: Programming Language :: Python :: 3
Classifier: Programming Language :: Python :: 3.10
Classifier: Programming Language :: Python :: 3.11
Requires-Dist: pySMART
Description-Content-Type: text/markdown
```
This gets ingested by https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/python-runtime-deps-check-hook.py, eventually causing a failure here due to an empty `requirement.specifier`:
https://github.com/NixOS/nixpkgs/blob/671803b6919f2814222ce25b8789927c8b03738e/pkgs/development/interpreters/python/hooks/python-runtime-deps-check-hook.py#L81-L85

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout https://github.com/Gigahawk/smartp/commit/6612b56f1a88a4242eb0c7fff3057b08ab62e949
2. Run `nix build`

### Expected behavior
A clear and concise description of what you expected to happen.

In this case, since there is no version specified in `METADATA`, I would expect the version check to be skipped.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285234
