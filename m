From: "skeet70" <skeet70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Wed, 22 Jan 2025 20:12:20 +0000
Message-ID: <366359.c2608173099@nixpkgs.nixlore.dev>
In-Reply-To: <366359@nixpkgs.nixlore.dev>
References: <366359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366359#issuecomment-2608173099
X-GitHub-Login: skeet70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#371743](https://github.com/NixOS/nixpkgs/pull/371743) is now in the nixos-unstable branch
> 
> Just to double check, [@skeet70](https://github.com/skeet70), is the issue fixed for you on Darwin now as well?

```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/d3c42f187194c26d9f0309a8ecc469d6c878ce33?narHash=sha256-cHar1vqHOOyC7f1%2BtVycPoWTfKIaqkoe1Q6TnKzuti4%3D' (2024-12-17)
  → 'github:nixos/nixpkgs/9e4d5190a9482a1fb9d18adf0bdb83c6e506eaab?narHash=sha256-nmKOgAU48S41dTPIXAq0AHZSehWUn6ZPrUKijHAMmIk%3D' (2025-01-21)
```

```
evaluating derivation 'git+file:///Users/.../ironcore-alloy#devShells.aarch64-darwin.default'direnv: ([/nix/store/r1hxmlsz24fq9hwwgxk1ki4lgcankc1r-direnv-2.35.0/bin/direnv export zsh]) is taking a while to execute. Use CTRL-C to give up.
error: builder for '/nix/store/d7c2pfbk0hcbm4fi43m40a4mv4r03n8c-hatch-1.14.0.drv' failed with exit code 1;
       last 25 log lines:
       >             f"""
       >             Creating environment: {script.id}
       >             Checking dependencies
       >             Syncing dependencies
       >             """
       >         )
       > E       AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ependencies\n'
       > E
       > E         Skipping 42 identical leading characters in diff, use -v to show
       > E           pendencies
       > E         - Syncing dependencies
       >
       > /private/tmp/nix-build-hatch-1.14.0.drv-0/source/tests/cli/run/test_run.py:2467: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists - AssertionError: assert 'MIT\n' == 'Setting up b...encies\nMIT\n'
       > FAILED tests/cli/run/test_run.py::test_sync_dependencies - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/cli/run/test_run.py::test_sync_project_dependencies - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/cli/run/test_run.py::test_sync_project_features - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/cli/run/test_run.py::test_dependency_hash_checking - AssertionError: assert 'Checking dependencies\n' == 'Checking dep...ependen...
       > FAILED tests/cli/version/test_version.py::test_no_compatibility_check_if_exists - AssertionError: assert '0.0.1\n' == 'Setting up b...ependencies\n'
       > FAILED tests/cli/env/test_create.py::test_sync_dependencies_uv - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
       > FAILED tests/cli/env/test_create.py::test_sync_dependencies_pip - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
       > FAILED tests/cli/run/test_run.py::TestScriptRunner::test_dependencies - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
       > FAILED tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
       > ================= 10 failed, 1457 passed, 53 skipped in 49.41s =================
       For full logs, run 'nix log /nix/store/d7c2pfbk0hcbm4fi43m40a4mv4r03n8c-hatch-1.14.0.drv'.
error: 1 dependencies of derivation '/nix/store/sd9nw436dyjcvlgyhldp5h139i5h5cky-nix-shell-env.drv' failed to build
```

I'm using unstable and the 01-21 version should have the change to skip the tests right? Or do I need to force it onto a different version?

edit: It looks like the skipped tests don't line up with the ones that are failing for me on darwin, which are mostly the same as the original report.
