From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pylint: build fails
Date: Thu, 16 Jan 2025 16:12:47 +0000
Message-ID: <374341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374341
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Pylint fails to build.
```nix
error: builder for '/nix/store/7cb9q8f0mzr7phmjpya1k1napnm7gg0a-python3.13-pylint-3.3.1.drv' failed with exit code 1;
       last 25 log lines:
       >
       >         def _mock_path(*args: str, **kwargs: Any) -> pathlib.Path:
       >             if args[0] == "/sys/fs/cgroup/cpu/cpu.shares":
       >                 return MagicMock(is_file=lambda: True)
       >             return pathlib_path(*args, **kwargs)
       >
       >         filepath = os.path.abspath(__file__)
       >         testargs = [filepath, "--jobs=0"]
       >         with _test_cwd(tmp_path):
       >             with pytest.raises(SystemExit) as err:
       >                 with patch("builtins.open", _mock_open):
       >                     with patch("pylint.lint.run.Path", _mock_path):
       >                         Run(testargs, reporter=Reporter())
       > >           assert err.value.code == 0
       > E           assert 2 == 0
       > E            +  where 2 = SystemExit(2).code
       > E            +    where SystemExit(2) = <ExceptionInfo SystemExit(2) tblen=3>.value
       >
       > tests/test_pylint_runners.py:102: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_self.py::TestRunTC::test_one_module_fatal_error - AssertionError: expected output status 1, got 3. Below pylint output:
       > FAILED tests/test_pylint_runners.py::test_runner[run_pylint] - assert 2 == 0
       > FAILED tests/test_pylint_runners.py::test_runner_with_arguments[run_pylint] - assert 2 == 0
       > FAILED tests/test_pylint_runners.py::test_pylint_run_jobs_equal_zero_dont_crash_with_cpu_fraction - assert 2 == 0
       > ============ 4 failed, 961 passed, 240 skipped, 5 xfailed in 49.59s ============
       For full logs, run 'nix log /nix/store/7cb9q8f0mzr7phmjpya1k1napnm7gg0a-python3.13-pylint-3.3.1.drv'.
error: 1 dependencies of derivation '/nix/store/3piga27a7ln5r7anm3jpbsmzd1x8j97w-python3.13-python-lsp-server-1.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fsx0xsksa647zk8xhxghcg52r3qxk1n1-python3-3.13.1-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q924jy4n8dpvnjli9vfw1ybqig6x838z-nix-shell-env.drv' failed to build
```
### Steps to reproduce

Just `nix develop` with the following Flake:
```nix
{
  description = "Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = { allowUnfree = true; };
        };
      in
      {
        # For nix develop
        devShell = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            (python313.withPackages (p: with p; [
              python-lsp-server
            ]))
          ];
        };
      });
}
```
### Expected behaviour

No build errors.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/374341
