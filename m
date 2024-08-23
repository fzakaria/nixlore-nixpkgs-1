From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.3.1 -> 0.3.2
Date: Fri, 23 Aug 2024 13:33:11 +0000
Message-ID: <336756.c2307106485@nixpkgs.nixlore.dev>
In-Reply-To: <336756@nixpkgs.nixlore.dev>
References: <336756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336756#issuecomment-2307106485
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336756` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- hatch
- hatch.dist

  4 packages built:

- python311Packages.uv
- python311Packages.uv.dist
- uv (python312Packages.uv)
- uv.dist (python312Packages.uv.dist)

**EDIT:**
Looks like the tests are failing for hatch, maybe due to logging changes in this recent version? uv itself looks fine, not sure if I should approve this though ahah.
```
       > FAILED tests/cli/run/test_run.py::test_dependency_hash_checking - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/cli/env/test_create.py::test_sync_dependencies_uv - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
       > FAILED tests/cli/run/test_run.py::test_install_python_specific - RuntimeError: generator didn't stop after throw()
       > FAILED tests/cli/run/test_run.py::test_install_python_max_compatible - RuntimeError: generator didn't stop after throw()
       > FAILED tests/cli/env/test_create.py::test_sync_dependencies_pip - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
       > FAILED tests/cli/run/test_run.py::test_update_python_specific - RuntimeError: generator didn't stop after throw()
       > FAILED tests/cli/env/test_create.py::test_features - AssertionError: assert 1 == 2
       > FAILED tests/cli/env/test_create.py::test_sync_dynamic_dependencies - AssertionError: assert 3 == 4
       > FAILED tests/cli/run/test_run.py::TestScriptRunner::test_dependencies - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
       > FAILED tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep.
```
