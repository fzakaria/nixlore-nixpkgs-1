From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: fix AGPL issues
Date: Mon, 02 Jun 2025 18:02:58 +0000
Message-ID: <413247.c2931852481@nixpkgs.nixlore.dev>
In-Reply-To: <413247@nixpkgs.nixlore.dev>
References: <413247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413247#issuecomment-2931852481
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413247`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/15398687367

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- pdm
- pdm.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- pdm
- pdm.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---

Error logs: `x86_64-darwin`

pdm
<pre>FAILED tests/cli/test_init.py::test_init_validate_python_requires - assert 'InvalidSpecifier' in "[PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n"
 +  where "[PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n" = RunResult(exit_code=1, stdout='Creating a pyproject.toml for PDM...\n', stderr="[PermissionError]: [Errno 1] Operation...d: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n", exception=None).stderr
FAILED tests/cli/test_init.py::test_init_command - RuntimeError: Call command ['init'] failed(1): [PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
WARNING: Add '-v' to see the detailed traceback
FAILED tests/cli/test_init.py::test_new_command - RuntimeError: Call command ['new', 'myproject'] failed(1): [PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
WARNING: Add '-v' to see the detailed traceback
FAILED tests/cli/test_init.py::test_init_command_library - assert 1 == 0
 +  where 1 = RunResult(exit_code=1, stdout='Creating a pyproject.toml for PDM...\n', stderr="[PermissionError]: [Errno 1] Operation...d: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n", exception=None).exit_code
FAILED tests/cli/test_init.py::test_init_auto_create_venv - assert 1 == 0
 +  where 1 = RunResult(exit_code=1, stdout='Creating a pyproject.toml for PDM...\n', stderr="[PermissionError]: [Errno 1] Operation...d: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n", exception=None).exit_code
FAILED tests/cli/test_init.py::test_init_auto_create_venv_specify_python - assert 1 == 0
 +  where 1 = RunResult(exit_code=1, stdout='Creating a pyproject.toml for PDM...\n', stderr="[PermissionError]: [Errno 1] Operation...d: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n", exception=None).exit_code
FAILED tests/cli/test_use.py::test_use_python_by_version - assert 1 == 0
 +  where 1 = RunResult(exit_code=1, stdout='', stderr="[PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n", exception=None).exit_code
FAILED tests/cli/test_use.py::test_use_remember_last_selection - PermissionError: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
FAILED tests/test_signals.py::test_post_init_signal - assert 1 == 0
 +  where 1 = RunResult(exit_code=1, stdout='Creating a pyproject.toml for PDM...\n', stderr="[PermissionError]: [Errno 1] Operation...d: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n", exception=None).exit_code
FAILED tests/test_project.py::test_find_interpreters_from_venv[virtualenv] - PermissionError: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
FAILED tests/test_project.py::test_find_interpreters_from_venv[venv] - PermissionError: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
======= 27 failed, 935 passed, 1 skipped, 4 errors in 103.97s (0:01:43) ========</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---

Error logs: `aarch64-darwin`

pdm
<pre>FAILED tests/cli/test_hooks.py::test_skip_option_from_signal[use-post_use] - RuntimeError: Call command ['use', '-f', '3.12', '--skip=post_use'] failed(1): [PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
WARNING: Add '-v' to see the detailed traceback
FAILED tests/cli/test_hooks.py::test_skip_all_option_from_signal[:all-init] - RuntimeError: Call command ['init', '--non-interactive', '--skip=:all'] failed(1): [PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
WARNING: Add '-v' to see the detailed traceback
FAILED tests/cli/test_hooks.py::test_skip_all_option_from_signal[:all-use] - RuntimeError: Call command ['use', '-f', '3.12', '--skip=:all'] failed(1): [PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
WARNING: Add '-v' to see the detailed traceback
FAILED tests/cli/test_hooks.py::test_skip_all_option_from_signal[:pre,:post-init] - RuntimeError: Call command ['init', '--non-interactive', '--skip=:pre,:post'] failed(1): [PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
WARNING: Add '-v' to see the detailed traceback
FAILED tests/cli/test_hooks.py::test_skip_all_option_from_signal[:pre,:post-use] - RuntimeError: Call command ['use', '-f', '3.12', '--skip=:pre,:post'] failed(1): [PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
WARNING: Add '-v' to see the detailed traceback
FAILED tests/cli/test_hooks.py::test_skip_pre_post_option_from_signal[pre-init] - RuntimeError: Call command ['init', '--non-interactive', '--skip=:pre'] failed(1): [PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
WARNING: Add '-v' to see the detailed traceback
FAILED tests/cli/test_use.py::test_use_python_by_version - assert 1 == 0
 +  where 1 = RunResult(exit_code=1, stdout='', stderr="[PermissionError]: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n", exception=None).exit_code
FAILED tests/cli/test_use.py::test_use_remember_last_selection - PermissionError: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
FAILED tests/test_signals.py::test_post_init_signal - assert 1 == 0
 +  where 1 = RunResult(exit_code=1, stdout='Creating a pyproject.toml for PDM...\n', stderr="[PermissionError]: [Errno 1] Operation...d: '/Library/Frameworks/Python.framework/Versions'\nWARNING: Add '-v' to see the detailed traceback\n", exception=None).exit_code
FAILED tests/test_project.py::test_find_interpreters_from_venv[virtualenv] - PermissionError: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
FAILED tests/test_project.py::test_find_interpreters_from_venv[venv] - PermissionError: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
============= 27 failed, 935 passed, 1 skipped, 3 errors in 45.16s =============</pre>
