From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Tue, 18 Jun 2024 20:21:52 +0000
Message-ID: <318995.c2176902636@nixpkgs.nixlore.dev>
In-Reply-To: <318995@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2176902636
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to v0.4.30 which was released today.

However, it crashes in a different way:
```
Running phase: unpackPhase
unpacking source archive /nix/store/sbky7hcqq756a9vyg7g76nq5l9z4wsz4-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Extracting Bazel installation...
WARNING: The following configs were expanded more than once: [mkl_open_source_only]. For repeatable flags, repeats are counted twice and may lead to unexpected behavior.
INFO: Options provided by the client:
  Inherited 'common' options: --isatty=1 --terminal_columns=0
INFO: Reading rc options for 'build' from /build/source/.bazelrc:
  Inherited 'common' options: --experimental_repo_remote_exec
INFO: Reading rc options for 'build' from /nix/store/62azw4ysqscs49zybmbdl21yh1yra7s2-bazel-rc:
  'build' options: --distdir=/nix/store/c74pr6dwc94w8aynj631xkna5gvmg20c-bazel-deps --extra_toolchains=@bazel_tools//tools/jdk:nonprebuilt_toolchain_definition --tool_java_runtime_version=local_jdk_11 --java_runtime_version=local_jdk_11
INFO: Reading rc options for 'build' from /build/source/.bazelrc:
  'build' options: --nocheck_visibility --apple_platform_type=macos --macos_minimum_os=10.14 --announce_rc --define open_source_build=true --spawn_strategy=standalone --enable_platform_specific_config --experimental_cc_shared_library --define=no_aws_support=true --define=no_gcp_support=true --define=no_hdfs_support=true --define=no_kafka_support=true --define=no_ignite_support=true --define=grpc_no_ares=true --define=tsl_link_protobuf=true -c opt --config=short_logs --copt=-DMLIR_PYTHON_PACKAGE_PREFIX=jaxlib.mlir. --@xla//xla/python:enable_gpu=false
INFO: Reading rc options for 'build' from /build/source/.jax_configure.bazelrc:
  'build' options: --strategy=Genrule=standalone --repo_env PYTHON_BIN_PATH=/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python --action_env=PYENV_ROOT --python_path=/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python --distinct_host_configuration=false --define PROTOBUF_INCLUDE_PATH=/nix/store/bhr113ijfjij5z3l8h0dzxd0836647wc-protobuf-25.3/include --config=mkl_open_source_only
INFO: Found applicable config definition build:short_logs in file /build/source/.bazelrc: --output_filter=DONT_MATCH_ANYTHING
INFO: Found applicable config definition build:mkl_open_source_only in file /build/source/.bazelrc: --define=tensorflow_mkldnn_contraction_kernel=1
INFO: Found applicable config definition build:avx_posix in file /build/source/.bazelrc: --copt=-mavx --host_copt=-mavx
INFO: Found applicable config definition build:mkl_open_source_only in file /build/source/.bazelrc: --define=tensorflow_mkldnn_contraction_kernel=1
INFO: Found applicable config definition build:linux in file /build/source/.bazelrc: --config=posix --copt=-Wno-unknown-warning-option --copt=-Wno-stringop-truncation --copt=-Wno-array-parameter
INFO: Found applicable config definition build:posix in file /build/source/.bazelrc: --copt=-fvisibility=hidden --copt=-Wno-sign-compare --cxxopt=-std=c++17 --host_cxxopt=-std=c++17
Loading: 
Loading: 
DEBUG: /build/output/external/xla/third_party/py/python_repo.bzl:99:14: 
HERMETIC_PYTHON_VERSION variable was not set correctly, using default version.
Python 3.11 will be used.
To select Python version, either set HERMETIC_PYTHON_VERSION env variable in
your shell:
  export HERMETIC_PYTHON_VERSION=3.12
OR pass it as an argument to bazel command directly or inside your .bazelrc
file:
  --repo_env=HERMETIC_PYTHON_VERSION=3.12
DEBUG: /build/output/external/xla/third_party/py/python_repo.bzl:110:10: Using hermetic Python 3.11
Loading: 
INFO: Repository python_x86_64-unknown-linux-gnu instantiated at:
  /build/source/WORKSPACE:24:23: in <toplevel>
  /build/output/external/xla/third_party/py/python_init_toolchains.bzl:9:35: in python_init_toolchains
  /build/output/external/rules_python/python/repositories.bzl:580:26: in python_register_toolchains
Repository rule python_repository defined at:
  /build/output/external/rules_python/python/repositories.bzl:404:36: in <toplevel>
java.util.logging.ErrorManager: 1
java.io.IOException: No space left on device
        at java.base/java.io.FileOutputStream.writeBytes(Native Method)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
Loading: 
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
Loading: 
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
Loading: 
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
Loading: 
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        at java.base/java.io.FileOutputStream.write(FileOutputStream.java:354)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
        File "/build/output/external/rules_python/python/repositories.bzl", line 175, column 34, in _python_repository_impl
                rctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error extracting /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535/cpython-3.11.6+20231002-x86_64-unknown-linux-gnu-install_only.tar.gz to /build/output/external/python_x86_64-unknown-linux-gnu/temp12096015298234464535: write (No space left on device)
Loading: 
        at com.google.common.io.CountingOutputStream.write(CountingOutputStream.java:52)        at java.base/sun.nio.cs.StreamEncoder.writeBytes(StreamEncoder.java:233)        at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:303) at java.base/sun.nio.cs.StreamEncoder.implWrite(StreamEncoder.java:281) at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:125)     at java.base/sun.nio.cs.StreamEncoder.write(StreamEncoder.java:135)     at java.base/java.io.OutputStreamWriter.write(OutputStreamWriter.java:226)      at java.base/java.io.Writer.write(Writer.java:249)      at com.google.devtools.build.lib.util.SimpleLogHandler$Output.write(SimpleLogHandler.java:765)  at com.google.devtools.build.lib.util.SimpleLogHandler.publish(SimpleLogHandler.java:434)       at java.logging/java.util.logging.Logger.log(Logger.java:979>
```
