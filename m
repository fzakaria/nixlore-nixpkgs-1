From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hatch check phase fails on darwin
Date: Thu, 08 Feb 2024 10:29:05 +0000
Message-ID: <287216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287216
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hatch doesn't build anymore. Seems a different issue than a year ago https://github.com/NixOS/nixpkgs/issues/209358

### Steps To Reproduce

This started failing again in `1.9.0`.



```
% nix shell nixpkgs#hatch                    
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: builder for '/nix/store/4mgjxh6ri2my6x0wfr2pmwfyv7qhnwkh-hatch-1.9.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/cli/run/test_run.py::test_sync_dependencies - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/python/test_core.py::TestGetInstalled::test_order - hatch.errors.PythonDistributionResolutionError: Could not find a default so...
       > FAILED tests/cli/env/test_create.py::test_features - AssertionError: assert 1 == 2
       > FAILED tests/cli/run/test_run.py::test_sync_project_dependencies - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/cli/run/test_run.py::test_sync_project_features - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/cli/run/test_run.py::test_dependency_hash_checking - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/cli/env/test_create.py::test_sync_dynamic_dependencies - AssertionError: assert 3 == 4
       > FAILED tests/cli/env/test_create.py::test_sync_dependencies - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
       > ================= 17 failed, 1628 passed, 55 skipped in 51.96s =================
       > /nix/store/ymqnr6q4slam0ns76mjpcjry70fa8h3i-stdenv-darwin/setup: line 1591: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/4mgjxh6ri2my6x0wfr2pmwfyv7qhnwkh-hatch-1.9.0.drv'.
       ```
```

### Expected behavior
It builds

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Related to https://github.com/NixOS/nixpkgs/pull/271586 ?

### Notify maintainers

@onny 


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287216
