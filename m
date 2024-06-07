From: "firecat53" <firecat53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Fri, 07 Jun 2024 15:56:51 +0000
Message-ID: <308121.c2155115337@nixpkgs.nixlore.dev>
In-Reply-To: <308121@nixpkgs.nixlore.dev>
References: <308121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308121#issuecomment-2155115337
X-GitHub-Login: firecat53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing the same failure both on 24.05 and unstable.
```
$ nix shell nixpkgs#hatch
error: builder for '/nix/store/j729hva67dd99xpdanbhrksn5i9wh43y-hatch-1.9.7.drv' failed with exit code 1;
       last 10 log lines:
       > INFO     root:builtin.py:58 find interpreter for spec PythonSpec()
       > INFO     root:builtin.py:65 proposed PythonInfo(spec=CPython3.11.9.final.0-64, exe=/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3.11, platform=linux, version='3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0]', encoding_fs_io=utf-8-utf-8)
       > DEBUG    root:builtin.py:67 accepted PythonInfo(spec=CPython3.11.9.final.0-64, exe=/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3.11, platform=linux, version='3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0]', encoding_fs_io=utf-8-utf-8)
       > =========================== short test summary info ============================
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_field_readme - TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpecte...
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_field_string - TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpecte...
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_field_complex - TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpecte...
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_plugin_dependencies_unmet - TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpecte...
       > ================= 4 failed, 1370 passed, 85 skipped in 14.15s ==================
       > /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/j729hva67dd99xpdanbhrksn5i9wh43y-hatch-1.9.7.drv'.
```
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240605.0b8e7a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/axfhzzkixwwdmxlrma7k8f65214acvml-source`
```
