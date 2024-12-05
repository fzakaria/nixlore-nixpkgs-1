From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.jaxlib-build: 0.4.28 -> 0.5
Date: Thu, 05 Dec 2024 16:18:56 +0000
Message-ID: <362120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362120
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. try to build an updated python312Packages.jaxlib-build on master

## Build log

With this update:
```diff
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index de7fea0a26e8..7bd264fa7836 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -59,7 +59,7 @@ let
     ;
 
   pname = "jaxlib";
-  version = "0.4.28";
+  version = "0.4.38";
 
   # It's necessary to consistently use backendStdenv when building with CUDA
   # support, otherwise we get libstdc++ errors downstream
@@ -228,8 +228,8 @@ let
       owner = "google";
       repo = "jax";
       # google/jax contains tags for jax and jaxlib. Only use jaxlib tags!
-      rev = "refs/tags/${pname}-v${version}";
-      hash = "sha256-qSHPwi3is6Ts7pz5s4KzQHBMbcjGp+vAOsejW3o36Ek=";
+      tag = "jax-v${version}";
+      hash = "sha256-H8I9Mkz6Ia1RxJmnuJOSevLGHN2J8ey59ZTlFx8YfnA=";
     };
 
     nativeBuildInputs = [
```
It fails to build
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lqp7gcrac7kf08rikw7p5haxmvi9a4nc-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Extracting Bazel installation...
WARNING: The following configs were expanded more than once: [mkl_open_source_only]. For repeatable flags, repeats are counted twice and may lead to unexpected behavior.
INFO: Options provided by the client:
  Inherited 'common' options: --isatty=1 --terminal_columns=0
INFO: Reading rc options for 'build' from /build/source/.bazelrc:
  Inherited 'common' options: --experimental_repo_remote_exec
INFO: Reading rc options for 'build' from /nix/store/g1b2w3g9mcghvk8msqwwy5mn5r9p3k2x-bazel-rc:
  'build' options: --distdir=/nix/store/fsdrskdv266wmhcn13xi22idnwzjib8c-bazel-deps --extra_toolchains=@bazel_tools//tools/jdk:nonprebuilt_toolchain_definition --tool_java_runtime_version=local_jdk_11 --java_runtime_version=local_jdk_11
INFO: Reading rc options for 'build' from /build/source/.bazelrc:
  'build' options: --announce_rc --spawn_strategy=local --enable_platform_specific_config --experimental_cc_shared_library --define=grpc_no_ares=true --define=tsl_link_protobuf=true -c opt --output_filter=DONT_MATCH_ANYTHING --copt=-DMLIR_PYTHON_PACKAGE_PREFIX=jaxlib.mlir.
INFO: Reading rc options for 'build' from /build/source/.jax_configure.bazelrc:
  'build' options: --strategy=Genrule=standalone --repo_env PYTHON_BIN_PATH=/nix/store/27x3z4civ4jrsk1206l48h2z9zmzn3gf-python3-3.12.8/bin/python --action_env=PYENV_ROOT --python_path=/nix/store/27x3z4civ4jrsk1206l48h2z9zmzn3gf-python3-3.12.8/bin/python --distinct_host_configuration=false --define PROTOBUF_INCLUDE_PATH=/nix/store/y3ykz05z0yd46p2q9z2a1bfdy46cgmw2-protobuf-29.2/include --config=mkl_open_source_only
INFO: Found applicable config definition build:mkl_open_source_only in file /build/source/.bazelrc: --define=tensorflow_mkldnn_contraction_kernel=1
INFO: Found applicable config definition build:avx_posix in file /build/source/.bazelrc: --copt=-mavx --host_copt=-mavx
INFO: Found applicable config definition build:mkl_open_source_only in file /build/source/.bazelrc: --define=tensorflow_mkldnn_contraction_kernel=1
INFO: Found applicable config definition build:linux in file /build/source/.bazelrc: --config=posix --copt=-Wno-unknown-warning-option --copt=-Wno-stringop-truncation --copt=-Wno-array-parameter
INFO: Found applicable config definition build:posix in file /build/source/.bazelrc: --copt=-fvisibility=hidden --copt=-Wno-sign-compare --cxxopt=-std=c++17 --host_cxxopt=-std=c++17
Loading: 
ERROR: Error computing the main repository mapping: cannot load '@xla//third_party/py:python_init_rules.bzl': no such file
```
This is the log of an earlier failure on staging where python312Packages.jax still referred to the build from source.

Build Log
```
>     self._CheckAgainstNumpy(np_fun, jnp_fun, args_maker)

[1m[31mtests/lax_numpy_reducers_test.py[0m:811: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mjax/_src/test_util.py[0m:1188: in _CheckAgainstNumpy
    self.assertAllClose(numpy_ans, lax_ans, check_dtypes=check_dtypes,
[1m[31mjax/_src/test_util.py[0m:1109: in assertAllClose
    self.assertArraysAllClose(x, y, check_dtypes=False, atol=atol, rtol=rtol,
[1m[31mjax/_src/test_util.py[0m:1074: in assertArraysAllClose
    _assert_numpy_allclose(x, y, atol=atol, rtol=rtol, err_msg=err_msg)
[1m[31mjax/_src/public_test_util.py[0m:127: in _assert_numpy_allclose
    np.testing.assert_allclose(a, b, **kw, err_msg=err_msg)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

args = (<function assert_allclose.<locals>.compare at 0x7ffc9fc81760>, array([[4294967294, 4294967293, 4294967293, 4294967293...4294967294, 4294967290]], dtype=uint32), array([[0, 0, 0, 0],
       [0, 0, 0, 0],
       [0, 0, 0, 0]], dtype=uint32))
kwds = {'equal_nan': True, 'err_msg': '', 'header': 'Not equal to tolerance rtol=1e-07, atol=0', 'strict': False, ...}

    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
[1m[31mE           AssertionError: [0m
[1m[31mE           Not equal to tolerance rtol=1e-07, atol=0[0m
[1m[31mE           [0m
[1m[31mE           Mismatched elements: 7 / 12 (58.3%)[0m
[1m[31mE           Max absolute difference among violations: 6[0m
[1m[31mE           Max relative difference among violations: inf[0m
[1m[31mE            ACTUAL: array([[4294967294, 4294967293, 4294967293, 4294967293],[0m
[1m[31mE                  [         0,          0,          0,          0],[0m
[1m[31mE                  [         0, 4294967294, 4294967294, 4294967290]], dtype=uint32)[0m
[1m[31mE            DESIRED: array([[0, 0, 0, 0],[0m
[1m[31mE                  [0, 0, 0, 0],[0m
[1m[31mE                  [0, 0, 0, 0]], dtype=uint32)[0m

[1m[31m/nix/store/m39g4rdzilni9qz18901b3cbxwlx49h8-python3-3.12.8/lib/python3.12/contextlib.py[0m:81: AssertionError
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUnique1[0m - AssertionError: Tuples differ: (3,) != (3, 1)
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUnique2[0m - AssertionError: Tuples differ: (2,) != (2, 1, 1)
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUnique4[0m - AssertionError: Tuples differ: (3,) != (3, 1)
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUniqueSize0[0m - AssertionError: Tuples differ: (4,) != (1, 4)
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUniqueSize4[0m - AssertionError: Tuples differ: (4,) != (1, 4)
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUniqueSize5[0m - AssertionError: Tuples differ: (1,) != (1, 1)
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUniqueSize6[0m - AssertionError: Tuples differ: (3,) != (3, 1)
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUniqueSize8[0m - AssertionError: Tuples differ: (4,) != (1, 1, 4)
[31mFAILED[0m tests/lax_numpy_test.py::[1mLaxBackedNumpyTests::testUniqueSize9[0m - AssertionError: Tuples differ: (3,) != (3, 1)
[31mFAILED[0m tests/lax_numpy_test.py::[1mNumpySignaturesTest::testWrappedSignaturesMatch[0m - AssertionError: {'clip': {'np_params': ['a', 'a_min', 'a_max', 'min', 'max'...
[31mFAILED[0m tests/lax_numpy_reducers_test.py::[1mJaxNumpyReducerTests::testCumulativeSum0[0m - AssertionError: 
[31m========== [31m[1m11 failed[0m, [32m25315 passed[0m, [33m9534 skipped[0m[31m in 977.35s (0:16:17)[0m[31m ==========[0m
```
## Additional context

Perhaps the update to Numpy 2 broke the tests?

## Metadata

## Notify maintainers

@samuela

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362120
