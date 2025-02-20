From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mealie
Date: Thu, 20 Feb 2025 15:42:12 +0000
Message-ID: <383680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383680
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixpkgs-unstable#mealie`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.mealie.x86_64-linux

### Relevant log output
```console
error: builder for '/nix/store/q036nx569lmml58i6rddc6q4vxrl14fw-mealie-2.3.0.drv' failed with exit code 4;
       last 25 log lines:
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest --ignore-glob=tests/unit_tests/services_tests/backup_v2_tests/test_backup_v2.py --ignore-glob=tests/unit_tests/services_tests/backup_v2_tests/test_alchemy_exporter.py --ignore-glob=tests/unit_tests/services_tests/scheduler/tasks/test_create_timeline_events.py --ignore-glob=tests/unit_tests/test_ingredient_parser.py --ignore-glob=tests/unit_tests/test_security.py
       > [WARNING|settings|L76] 2025-02-20T15:27:43: Secrets directory '/run/secrets' does not exist
       > ImportError while loading conftest '/build/source/tests/conftest.py'.
       > tests/conftest.py:28: in <module>
       >     from mealie.app import app
       > mealie/app.py:14: in <module>
       >     from mealie.routes import router, spa, utility_routes
       > mealie/routes/__init__.py:3: in <module>
       >     from . import (
       > mealie/routes/admin/__init__.py:3: in <module>
       >     from . import (
       > mealie/routes/admin/admin_debug.py:9: in <module>
       >     from mealie.services.openai import OpenAILocalImage, OpenAIService
       > mealie/services/openai/__init__.py:1: in <module>
       >     from .openai import OpenAIDataInjection, OpenAIImageExternal, OpenAILocalImage, OpenAIService
       > mealie/services/openai/openai.py:10: in <module>
       >     from openai.resources.chat.completions import ChatCompletion
       > E   ImportError: cannot import name 'ChatCompletion' from 'openai.resources.chat.completions' (/nix/store/6dqxkxp7qk1sw2425s6smxhrp86cfgni-python3.12-openai-1.63.0/lib/python3.12/site-packages/openai/resources/chat/completions/__init__.py). Did you mean: 'Completion'?
       For full logs, run 'nix log /nix/store/q036nx569lmml58i6rddc6q4vxrl14fw-mealie-2.3.0.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

### Notify maintainers

@litchipi @anoadragon453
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383680
