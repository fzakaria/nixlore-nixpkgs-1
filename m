From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Mon, 08 Jan 2024 11:00:28 +0000
Message-ID: <272838.c1880784989@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-1880784989
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A  few bazel/tf issues on darwin next:

The build runs on python3.11 at this point, but I get:
```
DEBUG: /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/source/tensorflow/tools/toolchains/python/python_repo.bzl:21:14: 
TF_PYTHON_VERSION variable was not set correctly, using default version. 3.10 Python
will be used.

To set Python version, run
export TF_PYTHON_VERSION=3.9
```
(`TF_PYTHON_VERSION = python.pythonVersion;` seems to solve it)

There's also this, but I don't think it actually breaks anything:
```
DEBUG: Rule 'python_aarch64-apple-darwin' indicated that a canonical reproducible form can be obtained by modifying arguments python_version = "3.11.6"
DEBUG: Repository python_aarch64-apple-darwin instantiated at:
  /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/source/WORKSPACE:35:27: in <toplevel>
  /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/repositories.bzl:506:26: in python_register_toolchains
Repository rule python_repository defined at:
  /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/repositories.bzl:334:36: in <toplevel>
```
~And finally pypi_portpicker is not available:~ xcode-select is not found, because it's not in nativeBuildInputs.
```
INFO: Repository pypi_portpicker instantiated at:
  /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/source/WORKSPACE:69:13: in <toplevel>
  /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/pypi/requirements.bzl:47:20: in install_deps
Repository rule whl_library defined at:
  /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/pip_install/pip_repository.bzl:726:30: in <toplevel>
ERROR: An error occurred during the fetch of repository 'pypi_portpicker':
   Traceback (most recent call last):
        File "/private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/pip_install/pip_repository.bzl", line 696, column 63, in _whl_library_impl
                environment = _create_repository_execution_environment(rctx),
        File "/private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/pip_install/pip_repository.bzl", line 219, column 47, in _create_repository_execution_environment
                cppflags.extend(_get_xcode_location_cflags(rctx))
        File "/private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/pip_install/pip_repository.bzl", line 99, column 38, in _get_xcode_location_cflags
                xcode_sdk_location = rctx.execute([xcode_select, "--print-path"])
Error in execute: Argument 0 of execute is neither a path, label, nor string.
ERROR: /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/source/WORKSPACE:69:13: fetching whl_library rule //external:pypi_portpicker: Traceback (most recent call last):
        File "/private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/pip_install/pip_repository.bzl", line 696, column 63, in _whl_library_impl
                environment = _create_repository_execution_environment(rctx),
        File "/private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/pip_install/pip_repository.bzl", line 219, column 47, in _create_repository_execution_environment
                cppflags.extend(_get_xcode_location_cflags(rctx))
        File "/private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/pip_install/pip_repository.bzl", line 99, column 38, in _get_xcode_location_cflags
                xcode_sdk_location = rctx.execute([xcode_select, "--print-path"])
Error in execute: Argument 0 of execute is neither a path, label, nor string.
ERROR: /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/source/tensorflow/dtensor/python/tests/BUILD:290:22: //tensorflow/dtensor/python/tests:multi_client_test_util depends on @pypi_portpicker//:pkg in repository @pypi_portpicker which failed to fetch. no such package '@pypi_portpicker//': Argument 0 of execute is neither a path, label, nor string.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted: 
INFO: Elapsed time: 145.580s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (93 packages loaded, 254 targets configured)

error: builder for '/nix/store/n833za00l2rhdyypb60y9z381gcq52p7-tensorflow-2.14.0-deps.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >          cppflags.extend(_get_xcode_location_cflags(rctx))
       >      File "/private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/pip_install/pip_repository.bzl", line 99, column 38, in _get_xcode_location_cflags
       >                xcode_sdk_location = rctx.execute([xcode_select, "--print-path"])
       > Error in execute: Argument 0 of execute is neither a path, label, nor string.
       > ERROR: /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/source/tensorflow/dtensor/python/tests/BUILD:290:22: //tensorflow/dtensor/python/tests:multi_client_test_util depends on @pypi_portpicker//:pkg in repository @pypi_portpicker which failed to fetch. no such package '@pypi_portpicker//': Argument 0 of execute is neither a path, label, nor string.
       > ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted:
       > INFO: Elapsed time: 145.580s
       > INFO: 0 processes.
       > FAILED: Build did NOT complete successfully (93 packages loaded, 254 targets configured)
       > 
       For full logs, run 'nix log /nix/store/n833za00l2rhdyypb60y9z381gcq52p7-tensorflow-2.14.0-deps.tar.gz.drv'.
```
Adding `xcbuild` to `nativeBuildInputs` for `stdenv.isDarwin` seems to solve that and the result hash for darwin-aarch is `sha256-7SwkyRdeTveml70/JXOZ11pPA+4jkUbt+cLPvEj+YX0=`

The fixup has issues with this: (which may also be the case on linux? but doesn't matter on darwin, because there's no elf)
```
post-installation fixup
checking for references to /private/tmp/nix-build-llvm-raw-tensorflow-2.14.0.drv-0/ in /nix/store/69l84c51cw9xsmpy3pfqpyfnfd4lhidw-llvm-raw-tensorflow-2.14.0...
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
```
