From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `tensorflow-gpu` - .tar.gz download failed `GET returned 404 Not Found`
Date: Tue, 10 Dec 2024 10:05:11 +0000
Message-ID: <363864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363864
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Set `cudaSupport = true` for the system to build. Rebuild the system.

## Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jy636qwb5bzyag808miwzcm8v1gac7n4-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/059cih80158c5l202hf37ds7kql7ilsq-source/0002-systemlib-Latest-absl-LTS-has-split-cord-libs.patch
patching file third_party/absl/system.absl.strings.BUILD
applying patch /nix/store/059cih80158c5l202hf37ds7kql7ilsq-source/0005-systemlib-Updates-for-Abseil-20220623-LTS.patch
patching file third_party/absl/system.absl.functional.BUILD
patching file third_party/absl/system.absl.random.BUILD
applying patch /nix/store/059cih80158c5l202hf37ds7kql7ilsq-source/0007-systemlibs-Add-well_known_types_py_pb2-target.patch
patching file third_party/systemlibs/protobuf.BUILD
applying patch /nix/store/v4gg19prx5gsclvz10az8lb52j2ac4ah-fix-layout-proto-duplicate-loading.patch
patching file tensorflow/python/BUILD
Hunk #1 succeeded at 5043 (offset 636 lines).
applying patch /nix/store/dik37ajgl39vwwrn2kjrfzm9714kkkx4-com_google_absl_add_log.patch
patching file third_party/absl/system.absl.base.BUILD
patching file third_party/absl/system.absl.log.BUILD
patching file third_party/absl/workspace.bzl
applying patch /nix/store/30yfi68k96k7hivqn1cpb073yqisz6w4-absl_py_argparse_flags.patch
patching file third_party/systemlibs/absl_py.absl.flags.BUILD
applying patch /nix/store/79vwly1bz4i9nq223d6yrcxk6g0bkm3g-protobuf_python.patch
patching file tensorflow/workspace2.bzl
patching file third_party/systemlibs/protobuf.python.BUILD
applying patch /nix/store/0axfx2c0svc6s1zm7g5zbpajxm4bvzw3-pybind11_protobuf_python_runtime_dep.patch
patching file tensorflow/workspace2.bzl
patching file third_party/pybind11_protobuf/python_runtime_dep.patch
applying patch /nix/store/26mixjax62wn0kzcyfqjqr6hfyj9qcn4-pybind11_protobuf_newer_version.patch
patching file tensorflow/workspace2.bzl
Hunk #1 succeeded at 873 (offset 1 line).
patching script interpreter paths in .
./configure: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/c/generate-pc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/c/experimental/ops/update_cpp_ops.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/debug/examples/v1/examples_v1_debug_errors_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/debug/examples/v1/examples_v1_debug_fibonacci_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/debug/examples/v1/examples_v1_debug_keras_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/debug/examples/v1/examples_v1_debug_mnist_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/debug/examples/v1/examples_v1_debug_tflearn_iris_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/debug/examples/v1/examples_v1_offline_analyzer_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/debug/examples/v1/examples_v1_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/debug/examples/v2/examples_v2_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/tpu/client/pip_package/build_pip_package.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/python/tpu/profiler/pip_package/build_pip_package.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/compiler/mlir/tensorflow/tests/reducer/unsupported-op-test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/compiler/xla/mlir_hlo/build_tools/build_mlir.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/compiler/xla/service/generate_test_hlo_checks.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python3"
./tensorflow/core/api_def/update_api_def.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/core/kernels/mlir_generated/build_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/go/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/acceleration/configuration/prev_is_different_than_current_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/delegates/gpu/cl/run_tests.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/delegates/gpu/cl/testing/run_delegate_testing.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/delegates/gpu/cl/testing/run_internal_api_samples.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/delegates/gpu/cl/testing/run_memory_sharing_sample.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/delegates/gpu/cl/testing/run_performance_profiling.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/delegates/utils/dummy_delegate/external_delegate_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/ios/build_frameworks.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/ios/hide_symbols_with_allowlist.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/java/build_aar_for_release.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/java/demo/gradlew: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/java/ovic/demo/gradlew: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/examples/ios/download_models.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/swift/docsgen/TensorFlowLiteSwift/scripts/download_frameworks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./tensorflow/lite/python/convert_file_to_c_source_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/lib_package/concat_licenses.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/tools/benchmark/ios/build_benchmark_framework.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/tools/build_aar.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/tools/build_aar_with_docker.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/tools/cmake/download_toolchains.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/tools/pip_package/build_pip_package_with_bazel.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/tools/pip_package/build_pip_package_with_cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/tools/pip_package/debian/rules: interpreter directive changed from "#!/usr/bin/make -f" to "/nix/store/9y5kd90fdbrq3r4yc9mpqn82f93zdgyq-gnumake-4.4.1/bin/make -f"
./tensorflow/lite/tools/pip_package/update_sources.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/lite/tools/pip_package/with_the_same_user: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/android/test/gradlew: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/build_rbe.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/android.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/android_full.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/benchmark.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/check_system_libs.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python"
./tensorflow/tools/ci_build/builds/cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/configured: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/docker_cpu_pip.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/docker_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/integration_tests.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/libtensorflow.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/pip_new.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/print_build_info.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/py_test_delegate.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/run_pip_tests.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/test_tutorials.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/test_user_ops.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/builds/with_the_same_user: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/ci_build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/code_link_check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/copy_binary.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python"
./tensorflow/tools/ci_build/devtoolset/build_devtoolset.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash -eu"
./tensorflow/tools/ci_build/devtoolset/fixlinks.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/devtoolset/rpm-patch.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash -eu"
./tensorflow/tools/ci_build/gpu_build/parallel_gpu_execute.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/build_and_install_python.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash -eu"
./tensorflow/tools/ci_build/install/install_auditwheel.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_bazel.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_bazel_from_source.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_bootstrap_deb_packages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_buildifier.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_buildifier_from_source.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_centos_pip_packages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_centos_python36.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_clang.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash -eu"
./tensorflow/tools/ci_build/install/install_cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_deb_packages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_gcc6.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_golang.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_golang_centos.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_golang_ppc64le.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_latest_clang.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash -eu"
./tensorflow/tools/ci_build/install/install_mpi.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_openblas_ppc64le.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_pi_python3.9_toolchain.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_pi_python3x_toolchain.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_pi_toolchain.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_pip_packages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_pip_packages_by_version.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash -eu"
./tensorflow/tools/ci_build/install/install_pip_packages_remote.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_proto3.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_python3.6_pip_packages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_python37.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/install/install_yum_packages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/cmake/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/cpu/run_cc_core.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/cpu/run_mkl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/cpu/run_py2_core.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/cpu/run_py3_contrib.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/cpu/run_py3_core.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/gpu/run_cc_core.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/gpu/run_mkl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/gpu/run_py3_core.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/libtensorflow.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/libtensorflow_cpu.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/libtensorflow_docker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/libtensorflow_gpu.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/libtensorflow_rocm.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/mkl/basic-mkl-gpu-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/mkl/basic-mkl-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/mkl/build-dev-container.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/mkl/install_openmpi_horovod.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/ppc64le/cpu/run_py2.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/ppc64le/cpu/run_py3.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/ppc64le/gpu/run_py2.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/ppc64le/gpu/run_py3.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/rocm/rocm_py310_pip.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/rocm/rocm_py36_pip.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/rocm/rocm_py37_pip.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/rocm/rocm_py38_pip.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/rocm/rocm_py39_pip.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/rocm/run_cpu.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/rocm/run_gpu_multi.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/linux/rocm/run_gpu_single.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/osx/cpu/run_contrib.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/osx/cpu/run_py2_cc_core.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/osx/cpu/run_py3_cc_core.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/osx/libtensorflow_cpu.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/osx/libtensorflow_gpu.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/osx/libtensorflow_rocm.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/pi/build_raspberry_pi.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/protobuf/protobuf_optimized_pip.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/update_version.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python"
./tensorflow/tools/ci_build/windows/libtensorflow_cpu.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/ci_build/xla/linux/gpu/run_py3.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/gcs_test/gcs_smoke.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/gcs_test/gcs_smoke_wrapper.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/lib_package/concat_licenses.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/lib_package/libtensorflow_java_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/lib_package/libtensorflow_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/pip_package/build_pip_package.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/builder.devtoolset/build_devtoolset.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash -eu"
./tensorflow/tools/tf_sig_build_dockerfiles/builder.devtoolset/fixlinks.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/builder.devtoolset/rpm-patch.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash -eu"
./tensorflow/tools/tf_sig_build_dockerfiles/devel.usertools/get_test_list.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/devel.usertools/rename_and_verify_wheels.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/devel.usertools/repack_libtensorflow.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/devel.usertools/setup_venv_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/devel.usertools/squash_testlogs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python3"
./tensorflow/tools/tf_sig_build_dockerfiles/setup.cuda.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/setup.packages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/setup.python.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./tensorflow/tools/tf_sig_build_dockerfiles/setup.sources.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./third_party/gpus/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc.tpl: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python"
./third_party/gpus/crosstool/clang/bin/crosstool_wrapper_driver_rocm.tpl: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python"
./tools/tf_env_collect.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in configure
You have bazel 5.4.1- (@non-git) installed.
Do you wish to build TensorFlow with ROCm support? [y/N]: No ROCm support will be enabled for TensorFlow.

Do you wish to build TensorFlow with TensorRT support? [y/N]: No TensorRT support will be enabled for TensorFlow.

/build/source/third_party/gpus/find_cuda_config.py:124: SyntaxWarning: invalid escape sequence '\s'
  match = re.match("\s*#\s*define %s\s+(\d+)" % name, line)
/build/source/third_party/gpus/find_cuda_config.py:263: SyntaxWarning: invalid escape sequence '\d'
  pattern = "Cuda compilation tools, release \d+\.\d+, V(\d+\.\d+\.\d+)"
/build/source/third_party/gpus/find_cuda_config.py:552: SyntaxWarning: invalid escape sequence '\w'
  match = re.match("^(/[^/ ]*)+/lib/\w+-linux-gnu/?$", os.environ[env_name])
Found CUDA 11.8 in:
    /nix/store/ynh6qy5gcdmn5682kvn4gwvf64wymdkh-cuda-11.8-dev-merged/lib
    /nix/store/ynh6qy5gcdmn5682kvn4gwvf64wymdkh-cuda-11.8-dev-merged/include
Found cuDNN 8 in:
    /nix/store/00prc6qzfqnqmrmfkxnsicwsf32vljf9-cudnn-merged/lib
    /nix/store/00prc6qzfqnqmrmfkxnsicwsf32vljf9-cudnn-merged/include


Do you want to use clang as CUDA compiler? [y/N]: nvcc will be used as CUDA compiler.

Please specify optimization flags to use during compilation when bazel option "--config=opt" is specified [Default is -Wno-sign-compare]: 

Would you like to interactively configure ./WORKSPACE for Android builds? [y/N]: Not configuring the WORKSPACE for Android builds.

Preconfigured Bazel build configs. You can use any of the below by adding "--config=<>" to your build command. See .bazelrc for more details.
	--config=mkl         	# Build with MKL support.
	--config=mkl_aarch64 	# Build with oneDNN and Compute Library for the Arm Architecture (ACL).
	--config=monolithic  	# Config for mostly static monolithic build.
	--config=numa        	# Build with NUMA support.
	--config=dynamic_kernels	# (Experimental) Build kernels into separate shared objects.
	--config=v1          	# Build with TensorFlow 1 API instead of TF 2 API.
Preconfigured Bazel build configs to DISABLE default on features:
	--config=nogcp       	# Disable GCP support.
	--config=nonccl      	# Disable NVIDIA NCCL support.
Configuration finished
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Extracting Bazel installation...
[32mINFO: [0mOptions provided by the client:
  Inherited 'common' options: --isatty=1 --terminal_columns=0
[32mINFO: [0mReading rc options for 'build' from /build/source/.bazelrc:
  Inherited 'common' options: --experimental_repo_remote_exec
[32mINFO: [0mReading rc options for 'build' from /nix/store/5mbiv8fjqfy4ynrxvjdj6hhcg97qv0sy-bazel-rc:
  'build' options: --distdir=/nix/store/8v0s0md3d6k876s1s48qc661blf9zp0j-bazel-deps --extra_toolchains=@bazel_tools//tools/jdk:nonprebuilt_toolchain_definition --tool_java_runtime_version=local_jdk_11 --java_runtime_version=local_jdk_11
[32mINFO: [0mReading rc options for 'build' from /build/source/.bazelrc:
  'build' options: --define framework_shared_object=true --define tsl_protobuf_header_only=true --define=use_fast_cpp_protos=true --define=allow_oversize_protos=true --spawn_strategy=standalone -c opt --announce_rc --define=grpc_no_ares=true --noincompatible_remove_legacy_whole_archive --enable_platform_specific_config --define=with_xla_support=true --config=short_logs --config=v2 --define=no_aws_support=true --define=no_hdfs_support=true --experimental_cc_shared_library --experimental_link_static_libraries_once=false --incompatible_enforce_config_setting_visibility
[32mINFO: [0mReading rc options for 'build' from /build/source/.tf_configure.bazelrc:
  'build' options: --action_env PYTHON_BIN_PATH=/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python3.12 --action_env PYTHON_LIB_PATH=/build/site-packages --python_path=/nix/store/34ajada96ygm157zh3fnzhivyh7ixgvk-python3-3.12.7-env/bin/python3.12 --define=with_xla_support=true --action_env TF_CUDA_PATHS=/nix/store/ynh6qy5gcdmn5682kvn4gwvf64wymdkh-cuda-11.8-dev-merged,/nix/store/00prc6qzfqnqmrmfkxnsicwsf32vljf9-cudnn-merged,/nix/store/abamsnxib30shcp1ijm7xs2frpvx3bn4-nccl-2.21.5-1 --action_env CUDA_TOOLKIT_PATH=/nix/store/ynh6qy5gcdmn5682kvn4gwvf64wymdkh-cuda-11.8-dev-merged --action_env TF_CUDA_COMPUTE_CAPABILITIES=6.0,6.1,7.0,7.5,8.0,8.6,8.9,9.0 --action_env GCC_HOST_COMPILER_PATH=/nix/store/wpr8p1xkvhi6sibi3lg1byiayb34phq2-gcc-wrapper-11.5.0/bin/gcc --config=cuda --action_env TF_SYSTEM_LIBS=absl_py,astor_archive,astunparse_archive,boringssl,com_github_grpc_grpc,com_google_absl,com_google_protobuf,curl,cython,dill_archive,double_conversion,flatbuffers,functools32_archive,gast_archive,gif,hwloc,icu,jsoncpp_git,libjpeg_turbo,nasm,nsync,opt_einsum_archive,org_sqlite,pasta,png,pybind11,six_archive,snappy,tblib_archive,termcolor_archive,typing_extensions_archive,wrapt,zlib --define=INCLUDEDIR=/nix/store/s22liqjaq5vin9bd71ygvzv33ngfcbbk-tensorflow-deps-merged/include --define=PROTOBUF_INCLUDE_PATH=/nix/store/lm78qfdy5232a6hmk5dx31rjl6n4b9b5-protobuf-21.12/include
[32mINFO: [0mReading rc options for 'build' from /build/source/.bazelrc:
  'build' options: --deleted_packages=tensorflow/compiler/mlir/tfrt,tensorflow/compiler/mlir/tfrt/benchmarks,tensorflow/compiler/mlir/tfrt/jit/python_binding,tensorflow/compiler/mlir/tfrt/jit/transforms,tensorflow/compiler/mlir/tfrt/python_tests,tensorflow/compiler/mlir/tfrt/tests,tensorflow/compiler/mlir/tfrt/tests/ir,tensorflow/compiler/mlir/tfrt/tests/analysis,tensorflow/compiler/mlir/tfrt/tests/jit,tensorflow/compiler/mlir/tfrt/tests/lhlo_to_tfrt,tensorflow/compiler/mlir/tfrt/tests/lhlo_to_jitrt,tensorflow/compiler/mlir/tfrt/tests/tf_to_corert,tensorflow/compiler/mlir/tfrt/tests/tf_to_tfrt_data,tensorflow/compiler/mlir/tfrt/tests/saved_model,tensorflow/compiler/mlir/tfrt/transforms/lhlo_gpu_to_tfrt_gpu,tensorflow/core/runtime_fallback,tensorflow/core/runtime_fallback/conversion,tensorflow/core/runtime_fallback/kernel,tensorflow/core/runtime_fallback/opdefs,tensorflow/core/runtime_fallback/runtime,tensorflow/core/runtime_fallback/util,tensorflow/core/tfrt/eager,tensorflow/core/tfrt/eager/backends/cpu,tensorflow/core/tfrt/eager/backends/gpu,tensorflow/core/tfrt/eager/core_runtime,tensorflow/core/tfrt/eager/cpp_tests/core_runtime,tensorflow/core/tfrt/gpu,tensorflow/core/tfrt/run_handler_thread_pool,tensorflow/core/tfrt/runtime,tensorflow/core/tfrt/saved_model,tensorflow/core/tfrt/graph_executor,tensorflow/core/tfrt/saved_model/tests,tensorflow/core/tfrt/tpu,tensorflow/core/tfrt/utils,tensorflow/core/tfrt/utils/debug
[32mINFO: [0mFound applicable config definition build:short_logs in file /build/source/.bazelrc: --output_filter=DONT_MATCH_ANYTHING
[32mINFO: [0mFound applicable config definition build:v2 in file /build/source/.bazelrc: --define=tf_api_version=2 --action_env=TF2_BEHAVIOR=1
[32mINFO: [0mFound applicable config definition build:cuda in file /build/source/.bazelrc: --repo_env TF_NEED_CUDA=1 --crosstool_top=@local_config_cuda//crosstool:toolchain --@local_config_cuda//:enable_cuda
[32mINFO: [0mFound applicable config definition build:linux in file /build/source/.bazelrc: --define=build_with_onednn_v2=true --host_copt=-w --copt=-Wno-all --copt=-Wno-extra --copt=-Wno-deprecated --copt=-Wno-deprecated-declarations --copt=-Wno-ignored-attributes --copt=-Wno-array-bounds --copt=-Wunused-result --copt=-Werror=unused-result --copt=-Wswitch --copt=-Werror=switch --copt=-Wno-error=unused-but-set-variable --define=PREFIX=/usr --define=LIBDIR=$(PREFIX)/lib --define=INCLUDEDIR=$(PREFIX)/include --define=PROTOBUF_INCLUDE_PATH=$(PREFIX)/include --cxxopt=-std=c++17 --host_cxxopt=-std=c++17 --config=dynamic_kernels --experimental_guard_against_concurrent_changes
[32mINFO: [0mFound applicable config definition build:dynamic_kernels in file /build/source/.bazelrc: --define=dynamic_loaded_kernels=true --copt=-DAUTOLOAD_DYNAMIC_KERNELS
[35mWARNING: [0mDownload from https://storage.googleapis.com/mirror.tensorflow.org/github.com/tensorflow/runtime/archive/7d879c8b161085a4374ea481b93a52adb19c0529.tar.gz failed: class java.io.FileNotFoundException GET returned 404 Not Found
[35mWARNING: [0mDownload from https://storage.googleapis.com/mirror.tensorflow.org/github.com/llvm/llvm-project/archive/dc275fd03254d67d29cc70a5a0569acf24d2280d.tar.gz failed: class java.io.FileNotFoundException GET returned 404 Not Found
[32mINFO: [0mRepository local_config_cuda instantiated at:
  /build/source/WORKSPACE:15:14: in <toplevel>
  /build/source/tensorflow/workspace2.bzl:966:19: in workspace
  /build/source/tensorflow/workspace2.bzl:101:19: in _tf_toolchains
Repository rule cuda_configure defined at:
  /build/source/third_party/gpus/cuda_configure.bzl:1484:33: in <toplevel>
[31m[1mERROR: [0mAn error occurred during the fetch of repository 'local_config_cuda':
   Traceback (most recent call last):
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 1437, column 38, in _cuda_autoconf_impl
		_create_local_cuda_repository(repository_ctx)
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 1013, column 35, in _create_local_cuda_repository
		cuda_config = _get_cuda_config(repository_ctx, find_cuda_config_script)
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 695, column 30, in _get_cuda_config
		config = find_cuda_config(repository_ctx, find_cuda_config_script, ["cuda", "cudnn"])
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 672, column 41, in find_cuda_config
		exec_result = _exec_find_cuda_config(repository_ctx, script_path, cuda_libraries)
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 666, column 19, in _exec_find_cuda_config
		return execute(repository_ctx, [python_bin, "-c", decompress_and_execute_cmd])
	File "/build/source/third_party/remote_config/common.bzl", line 230, column 13, in execute
		fail(
Error in fail: Repository command failed
/build/output/external/local_config_cuda/script.py:124: SyntaxWarning: invalid escape sequence '\s'
  match = re.match("\s*#\s*define %s\s+(\d+)" % name, line)
/build/output/external/local_config_cuda/script.py:263: SyntaxWarning: invalid escape sequence '\d'
  pattern = "Cuda compilation tools, release \d+\.\d+, V(\d+\.\d+\.\d+)"
/build/output/external/local_config_cuda/script.py:552: SyntaxWarning: invalid escape sequence '\w'
  match = re.match("^(/[^/ ]*)+/lib/\w+-linux-gnu/?$", os.environ[env_name])
[31m[1mERROR: [0m/build/source/WORKSPACE:15:14: fetching cuda_configure rule //external:local_config_cuda: Traceback (most recent call last):
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 1437, column 38, in _cuda_autoconf_impl
		_create_local_cuda_repository(repository_ctx)
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 1013, column 35, in _create_local_cuda_repository
		cuda_config = _get_cuda_config(repository_ctx, find_cuda_config_script)
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 695, column 30, in _get_cuda_config
		config = find_cuda_config(repository_ctx, find_cuda_config_script, ["cuda", "cudnn"])
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 672, column 41, in find_cuda_config
		exec_result = _exec_find_cuda_config(repository_ctx, script_path, cuda_libraries)
	File "/build/source/third_party/gpus/cuda_configure.bzl", line 666, column 19, in _exec_find_cuda_config
		return execute(repository_ctx, [python_bin, "-c", decompress_and_execute_cmd])
	File "/build/source/third_party/remote_config/common.bzl", line 230, column 13, in execute
		fail(
Error in fail: Repository command failed
/build/output/external/local_config_cuda/script.py:124: SyntaxWarning: invalid escape sequence '\s'
  match = re.match("\s*#\s*define %s\s+(\d+)" % name, line)
/build/output/external/local_config_cuda/script.py:263: SyntaxWarning: invalid escape sequence '\d'
  pattern = "Cuda compilation tools, release \d+\.\d+, V(\d+\.\d+\.\d+)"
/build/output/external/local_config_cuda/script.py:552: SyntaxWarning: invalid escape sequence '\w'
  match = re.match("^(/[^/ ]*)+/lib/\w+-linux-gnu/?$", os.environ[env_name])
INFO: Found applicable config definition build:cuda in file /build/source/.bazelrc: --repo_env TF_NEED_CUDA=1 --crosstool_top=@local_config_cuda//crosstool:toolchain --@local_config_cuda//:enable_cuda
ERROR: @local_config_cuda//:enable_cuda :: Error loading option @local_config_cuda//:enable_cuda: Repository command failed
/build/output/external/local_config_cuda/script.py:124: SyntaxWarning: invalid escape sequence '\s'
  match = re.match("\s*#\s*define %s\s+(\d+)" % name, line)
/build/output/external/local_config_cuda/script.py:263: SyntaxWarning: invalid escape sequence '\d'
  pattern = "Cuda compilation tools, release \d+\.\d+, V(\d+\.\d+\.\d+)"
/build/output/external/local_config_cuda/script.py:552: SyntaxWarning: invalid escape sequence '\w'
  match = re.match("^(/[^/ ]*)+/lib/\w+-linux-gnu/?$", os.environ[env_name])
```
## Additional context

Using flakes, `nixpkgs-24.11`.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241208.1b6d067`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(giulio): `""`
 - nixpkgs: `/nix/store/f5h0s1i0pnvfvbcgh6z29lq25wzl47hp-source`
 ```
## Notify maintainers

@jyp and @abbradar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363864
