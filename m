From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] envoy: move to by-name
Date: Sun, 15 Sep 2024 12:47:36 +0000
Message-ID: <342061.patch.00e9c6bafcf8@nixpkgs.nixlore.dev>
In-Reply-To: <342061@nixpkgs.nixlore.dev>
References: <342061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342061/commits/00e9c6bafcf8b628cf74e60a6e95001eb22363db
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-nixpkgs-use-system-Python.patch      |  88 ++++++++
 .../en/envoy/0002-nixpkgs-use-system-Go.patch |  41 ++++
 ...03-nixpkgs-use-system-C-C-toolchains.patch |  30 +++
 pkgs/by-name/en/envoy/package.nix             | 210 ++++++++++++++++++
 .../0001-nixpkgs-use-system-Python.patch      |  88 --------
 .../envoy/0002-nixpkgs-use-system-Go.patch    |  41 ----
 ...03-nixpkgs-use-system-C-C-toolchains.patch |  30 ---
 pkgs/servers/http/envoy/default.nix           | 210 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 9 files changed, 370 insertions(+), 370 deletions(-)
 create mode 100644 pkgs/by-name/en/envoy/0001-nixpkgs-use-system-Python.patch
 create mode 100644 pkgs/by-name/en/envoy/0002-nixpkgs-use-system-Go.patch
 create mode 100644 pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
 create mode 100644 pkgs/by-name/en/envoy/package.nix
 delete mode 100644 pkgs/servers/http/envoy/0001-nixpkgs-use-system-Python.patch
 delete mode 100644 pkgs/servers/http/envoy/0002-nixpkgs-use-system-Go.patch
 delete mode 100644 pkgs/servers/http/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
 delete mode 100644 pkgs/servers/http/envoy/default.nix

diff --git a/pkgs/by-name/en/envoy/0001-nixpkgs-use-system-Python.patch b/pkgs/by-name/en/envoy/0001-nixpkgs-use-system-Python.patch
new file mode 100644
index 000000000000..9e58599e5943
--- /dev/null
+++ b/pkgs/by-name/en/envoy/0001-nixpkgs-use-system-Python.patch
@@ -0,0 +1,88 @@
+From 07af89ac82e0c5876590f89284795bffa4b0e1c8 Mon Sep 17 00:00:00 2001
+From: Paul Meyer <49727155+katexochen@users.noreply.github.com>
+Date: Mon, 22 Apr 2024 11:52:59 +0200
+Subject: [PATCH 1/3] nixpkgs: use system Python
+
+Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
+---
+ bazel/python_dependencies.bzl | 11 ++++-------
+ bazel/repositories_extra.bzl  | 17 +----------------
+ 2 files changed, 5 insertions(+), 23 deletions(-)
+
+diff --git a/bazel/python_dependencies.bzl b/bazel/python_dependencies.bzl
+index b015e851c0..53a2c93c59 100644
+--- a/bazel/python_dependencies.bzl
++++ b/bazel/python_dependencies.bzl
+@@ -1,28 +1,25 @@
+ load("@com_google_protobuf//bazel:system_python.bzl", "system_python")
+-load("@envoy_toolshed//:packages.bzl", "load_packages")
+-load("@python3_11//:defs.bzl", "interpreter")
+ load("@rules_python//python:pip.bzl", "pip_parse")
+ 
+ def envoy_python_dependencies():
+-    # TODO(phlax): rename base_pip3 -> pip3 and remove this
+-    load_packages()
++    pip_parse(
++        name = "pip3",
++        requirements_lock = "@envoy_toolshed//:requirements.txt",
++    )
+     pip_parse(
+         name = "base_pip3",
+-        python_interpreter_target = interpreter,
+         requirements_lock = "@envoy//tools/base:requirements.txt",
+         extra_pip_args = ["--require-hashes"],
+     )
+ 
+     pip_parse(
+         name = "dev_pip3",
+-        python_interpreter_target = interpreter,
+         requirements_lock = "@envoy//tools/dev:requirements.txt",
+         extra_pip_args = ["--require-hashes"],
+     )
+ 
+     pip_parse(
+         name = "fuzzing_pip3",
+-        python_interpreter_target = interpreter,
+         requirements_lock = "@rules_fuzzing//fuzzing:requirements.txt",
+         extra_pip_args = ["--require-hashes"],
+     )
+diff --git a/bazel/repositories_extra.bzl b/bazel/repositories_extra.bzl
+index 7fd1dc4095..001de36a16 100644
+--- a/bazel/repositories_extra.bzl
++++ b/bazel/repositories_extra.bzl
+@@ -2,19 +2,11 @@ load("@aspect_bazel_lib//lib:repositories.bzl", "aspect_bazel_lib_dependencies")
+ load("@com_github_rules_proto_grpc//:repositories.bzl", "rules_proto_grpc_toolchains")
+ load("@emsdk//:deps.bzl", emsdk_deps = "deps")
+ load("@proxy_wasm_cpp_host//bazel/cargo/wasmtime:crates.bzl", "wasmtime_fetch_remote_crates")
+-load("@rules_python//python:repositories.bzl", "py_repositories", "python_register_toolchains")
++load("@rules_python//python:repositories.bzl", "py_repositories")
+ load("//bazel/external/cargo:crates.bzl", "raze_fetch_remote_crates")
+ 
+-def _python_minor_version(python_version):
+-    return "_".join(python_version.split(".")[:-1])
+-
+-# Python version for `rules_python`
+-PYTHON_VERSION = "3.11.9"
+-PYTHON_MINOR_VERSION = _python_minor_version(PYTHON_VERSION)
+-
+ # Envoy deps that rely on a first stage of dependency loading in envoy_dependencies().
+ def envoy_dependencies_extra(
+-        python_version = PYTHON_VERSION,
+         ignore_root_user_error = False):
+     emsdk_deps()
+     raze_fetch_remote_crates()
+@@ -22,11 +14,4 @@ def envoy_dependencies_extra(
+     rules_proto_grpc_toolchains()
+     py_repositories()
+ 
+-    # Registers underscored Python minor version - eg `python3_10`
+-    python_register_toolchains(
+-        name = "python%s" % _python_minor_version(python_version),
+-        python_version = python_version,
+-        ignore_root_user_error = ignore_root_user_error,
+-    )
+-
+     aspect_bazel_lib_dependencies()
+-- 
+2.45.1
+
diff --git a/pkgs/by-name/en/envoy/0002-nixpkgs-use-system-Go.patch b/pkgs/by-name/en/envoy/0002-nixpkgs-use-system-Go.patch
new file mode 100644
index 000000000000..bc48b48f7302
--- /dev/null
+++ b/pkgs/by-name/en/envoy/0002-nixpkgs-use-system-Go.patch
@@ -0,0 +1,41 @@
+From 06b51e6a0c14e5ad7cfc1dc801561e6e6e1b2014 Mon Sep 17 00:00:00 2001
+From: Paul Meyer <49727155+katexochen@users.noreply.github.com>
+Date: Mon, 22 Apr 2024 11:58:00 +0200
+Subject: [PATCH 2/3] nixpkgs: use system Go
+
+Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
+---
+ bazel/dependency_imports.bzl | 2 +-
+ bazel/repositories.bzl       | 3 ---
+ 2 files changed, 1 insertion(+), 4 deletions(-)
+
+diff --git a/bazel/dependency_imports.bzl b/bazel/dependency_imports.bzl
+index 1bf6c54a25..4e55a129e4 100644
+--- a/bazel/dependency_imports.bzl
++++ b/bazel/dependency_imports.bzl
+@@ -18,7 +18,7 @@ load("@rules_rust//rust:defs.bzl", "rust_common")
+ load("@rules_rust//rust:repositories.bzl", "rules_rust_dependencies", "rust_register_toolchains", "rust_repository_set")
+ 
+ # go version for rules_go
+-GO_VERSION = "1.20"
++GO_VERSION = "host"
+ 
+ JQ_VERSION = "1.7"
+ YQ_VERSION = "4.24.4"
+diff --git a/bazel/repositories.bzl b/bazel/repositories.bzl
+index 02f7abd725..aad9adac24 100644
+--- a/bazel/repositories.bzl
++++ b/bazel/repositories.bzl
+@@ -246,9 +246,6 @@ def _go_deps(skip_targets):
+     if "io_bazel_rules_go" not in skip_targets:
+         external_http_archive(
+             name = "io_bazel_rules_go",
+-            # TODO(wrowe, sunjayBhatia): remove when Windows RBE supports batch file invocation
+-            patch_args = ["-p1"],
+-            patches = ["@envoy//bazel:rules_go.patch"],
+         )
+         external_http_archive("bazel_gazelle")
+ 
+-- 
+2.45.1
+
diff --git a/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch b/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
new file mode 100644
index 000000000000..ca304f1d817a
--- /dev/null
+++ b/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
@@ -0,0 +1,30 @@
+From 1213bbf5583c6615f719e0acf5f568e08bca5b35 Mon Sep 17 00:00:00 2001
+From: Paul Meyer <49727155+katexochen@users.noreply.github.com>
+Date: Mon, 22 Apr 2024 11:59:22 +0200
+Subject: [PATCH 3/3] nixpkgs: use system C/C++ toolchains
+
+Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
+---
+ bazel/dependency_imports.bzl | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/bazel/dependency_imports.bzl b/bazel/dependency_imports.bzl
+index 4e55a129e4..6c2a5f0d82 100644
+--- a/bazel/dependency_imports.bzl
++++ b/bazel/dependency_imports.bzl
+@@ -24,7 +24,11 @@ JQ_VERSION = "1.7"
+ YQ_VERSION = "4.24.4"
+ 
+ def envoy_dependency_imports(go_version = GO_VERSION, jq_version = JQ_VERSION, yq_version = YQ_VERSION):
+-    rules_foreign_cc_dependencies()
++    rules_foreign_cc_dependencies(
++        register_default_tools=False,  # no prebuilt toolchains
++	    register_built_tools=False,  # nor from source
++	    register_preinstalled_tools=True,  # use host tools (default)
++    )
+     go_rules_dependencies()
+     go_register_toolchains(go_version)
+     if go_version != "host":
+-- 
+2.45.1
+
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
new file mode 100644
index 000000000000..0b57e3b37b8c
--- /dev/null
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -0,0 +1,210 @@
+{
+  lib,
+  bazel_6,
+  bazel-gazelle,
+  buildBazelPackage,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  gn,
+  go,
+  jdk,
+  ninja,
+  patchelf,
+  python3,
+  linuxHeaders,
+  nixosTests,
+
+  # v8 (upstream default), wavm, wamr, wasmtime, disabled
+  wasmRuntime ? "wamr",
+}:
+
+let
+  srcVer = {
+    # We need the commit hash, since Bazel stamps the build with it.
+    # However, the version string is more useful for end-users.
+    # These are contained in a attrset of their own to make it obvious that
+    # people should update both.
+    version = "1.31.1";
+    rev = "1f44388cee449c9dae8ae34c0b4f09036bcbf560";
+    hash = "sha256-XvlF3hMS2PH87HgFwKoFzxHDYgRjZmxn02L1aLwYOrY=";
+  };
+
+  # these need to be updated for any changes to fetchAttrs
+  depsHash =
+    {
+      x86_64-linux = "sha256-9KXZdSvRfi5mWOSotG//+ljsx64I4bYwzbeQFuCIwDE=";
+      aarch64-linux = "sha256-knrCfUYUL+bYuHSNrNeX3SwoGDf2rLYNXuukEmj4BjA=";
+    }
+    .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
+in
+buildBazelPackage {
+  pname = "envoy";
+  inherit (srcVer) version;
+  bazel = bazel_6;
+  src = fetchFromGitHub {
+    owner = "envoyproxy";
+    repo = "envoy";
+    inherit (srcVer) hash rev;
+
+    postFetch = ''
+      chmod -R +w $out
+      rm $out/.bazelversion
+      echo ${srcVer.rev} > $out/SOURCE_VERSION
+    '';
+  };
+
+  postPatch = ''
+    sed -i 's,#!/usr/bin/env python3,#!${python3}/bin/python,' bazel/foreign_cc/luajit.patch
+    sed -i '/javabase=/d' .bazelrc
+    sed -i '/"-Werror"/d' bazel/envoy_internal.bzl
+  '';
+
+  patches = [
+    # use system Python, not bazel-fetched binary Python
+    ./0001-nixpkgs-use-system-Python.patch
+
+    # use system Go, not bazel-fetched binary Go
+    ./0002-nixpkgs-use-system-Go.patch
+
+    # use system C/C++ tools
+    ./0003-nixpkgs-use-system-C-C-toolchains.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    gn
+    go
+    jdk
+    ninja
+    patchelf
+  ];
+
+  buildInputs = [ linuxHeaders ];
+
+  fetchAttrs = {
+    sha256 = depsHash;
+    dontUseCmakeConfigure = true;
+    dontUseGnConfigure = true;
+    preInstall = ''
+      # Strip out the path to the build location (by deleting the comment line).
+      find $bazelOut/external -name requirements.bzl | while read requirements; do
+        sed -i '/# Generated from /d' "$requirements"
+      done
+
+      # Remove references to paths in the Nix store.
+      sed -i \
+        -e 's,${python3},__NIXPYTHON__,' \
+        -e 's,${stdenv.shellPackage},__NIXSHELL__,' \
+        $bazelOut/external/com_github_luajit_luajit/build.py \
+        $bazelOut/external/local_config_sh/BUILD \
+        $bazelOut/external/*_pip3/BUILD.bazel
+
+      rm -r $bazelOut/external/go_sdk
+      rm -r $bazelOut/external/local_jdk
+      rm -r $bazelOut/external/bazel_gazelle_go_repository_tools/bin
+
+      # Remove compiled python
+      find $bazelOut -name '*.pyc' -delete
+
+      # Remove Unix timestamps from go cache.
+      rm -rf $bazelOut/external/bazel_gazelle_go_repository_cache/{gocache,pkg/mod/cache,pkg/sumdb}
+
+      # fix tcmalloc failure https://github.com/envoyproxy/envoy/issues/30838
+      sed -i '/TCMALLOC_GCC_FLAGS = \[/a"-Wno-changes-meaning",' $bazelOut/external/com_github_google_tcmalloc/tcmalloc/copts.bzl
+    '';
+  };
+  buildAttrs = {
+    dontUseCmakeConfigure = true;
+    dontUseGnConfigure = true;
+    dontUseNinjaInstall = true;
+    preConfigure = ''
+      # Make executables work, for the most part.
+      find $bazelOut/external -type f -executable | while read execbin; do
+        file "$execbin" | grep -q ': ELF .*, dynamically linked,' || continue
+        patchelf \
+          --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
+          "$execbin"
+      done
+
+      ln -s ${bazel-gazelle}/bin $bazelOut/external/bazel_gazelle_go_repository_tools/bin
+
+      sed -i 's,#!/usr/bin/env bash,#!${stdenv.shell},' $bazelOut/external/rules_foreign_cc/foreign_cc/private/framework/toolchains/linux_commands.bzl
+
+      # Add paths to Nix store back.
+      sed -i \
+        -e 's,__NIXPYTHON__,${python3},' \
+        -e 's,__NIXSHELL__,${stdenv.shellPackage},' \
+        $bazelOut/external/com_github_luajit_luajit/build.py \
+        $bazelOut/external/local_config_sh/BUILD \
+        $bazelOut/external/*_pip3/BUILD.bazel
+    '';
+    installPhase = ''
+      install -Dm0755 bazel-bin/source/exe/envoy-static $out/bin/envoy
+    '';
+  };
+
+  removeRulesCC = false;
+  removeLocalConfigCc = true;
+  removeLocal = false;
+  bazelTargets = [ "//source/exe:envoy-static" ];
+  bazelBuildFlags =
+    [
+      "-c opt"
+      "--spawn_strategy=standalone"
+      "--noexperimental_strict_action_env"
+      "--cxxopt=-Wno-error"
+      "--linkopt=-Wl,-z,noexecstack"
+
+      # Force use of system Java.
+      "--extra_toolchains=@local_jdk//:all"
+      "--java_runtime_version=local_jdk"
+      "--tool_java_runtime_version=local_jdk"
+
+      # undefined reference to 'grpc_core::*Metadata*::*Memento*
+      #
+      # During linking of the final binary, we see undefined references to grpc_core related symbols.
+      # The missing symbols would be instantiations of a template class from https://github.com/grpc/grpc/blob/v1.59.4/src/core/lib/transport/metadata_batch.h
+      # "ParseMemento" and "MementoToValue" are only implemented for some types
+      # and appear unused and unimplemented for the undefined cases reported by the linker.
+      "--linkopt=-Wl,--unresolved-symbols=ignore-in-object-files"
+
+      "--define=wasm=${wasmRuntime}"
+    ]
+    ++ (lib.optionals stdenv.isAarch64 [
+      # external/com_github_google_tcmalloc/tcmalloc/internal/percpu_tcmalloc.h:611:9: error: expected ':' or '::' before '[' token
+      #   611 |       : [end_ptr] "=&r"(end_ptr), [cpu_id] "=&r"(cpu_id),
+      #       |         ^
+      "--define=tcmalloc=disabled"
+    ]);
+
+  bazelFetchFlags = [
+    "--define=wasm=${wasmRuntime}"
+
+    # https://github.com/bazelbuild/rules_go/issues/3844
+    "--repo_env=GOPROXY=https://proxy.golang.org,direct"
+    "--repo_env=GOSUMDB=sum.golang.org"
+  ];
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  passthru.tests = {
+    envoy = nixosTests.envoy;
+    # tested as a core component of Pomerium
+    pomerium = nixosTests.pomerium;
+  };
+
+  meta = with lib; {
+    homepage = "https://envoyproxy.io";
+    changelog = "https://github.com/envoyproxy/envoy/releases/tag/v${version}";
+    description = "Cloud-native edge and service proxy";
+    mainProgram = "envoy";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lukegb ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+}
diff --git a/pkgs/servers/http/envoy/0001-nixpkgs-use-system-Python.patch b/pkgs/servers/http/envoy/0001-nixpkgs-use-system-Python.patch
deleted file mode 100644
index 9e58599e5943..000000000000
--- a/pkgs/servers/http/envoy/0001-nixpkgs-use-system-Python.patch
+++ /dev/null
@@ -1,88 +0,0 @@
-From 07af89ac82e0c5876590f89284795bffa4b0e1c8 Mon Sep 17 00:00:00 2001
-From: Paul Meyer <49727155+katexochen@users.noreply.github.com>
-Date: Mon, 22 Apr 2024 11:52:59 +0200
-Subject: [PATCH 1/3] nixpkgs: use system Python
-
-Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
----
- bazel/python_dependencies.bzl | 11 ++++-------
- bazel/repositories_extra.bzl  | 17 +----------------
- 2 files changed, 5 insertions(+), 23 deletions(-)
-
-diff --git a/bazel/python_dependencies.bzl b/bazel/python_dependencies.bzl
-index b015e851c0..53a2c93c59 100644
---- a/bazel/python_dependencies.bzl
-+++ b/bazel/python_dependencies.bzl
-@@ -1,28 +1,25 @@
- load("@com_google_protobuf//bazel:system_python.bzl", "system_python")
--load("@envoy_toolshed//:packages.bzl", "load_packages")
--load("@python3_11//:defs.bzl", "interpreter")
- load("@rules_python//python:pip.bzl", "pip_parse")
- 
- def envoy_python_dependencies():
--    # TODO(phlax): rename base_pip3 -> pip3 and remove this
--    load_packages()
-+    pip_parse(
-+        name = "pip3",
-+        requirements_lock = "@envoy_toolshed//:requirements.txt",
-+    )
-     pip_parse(
-         name = "base_pip3",
--        python_interpreter_target = interpreter,
-         requirements_lock = "@envoy//tools/base:requirements.txt",
-         extra_pip_args = ["--require-hashes"],
-     )
- 
-     pip_parse(
-         name = "dev_pip3",
--        python_interpreter_target = interpreter,
-         requirements_lock = "@envoy//tools/dev:requirements.txt",
-         extra_pip_args = ["--require-hashes"],
-     )
- 
-     pip_parse(
-         name = "fuzzing_pip3",
--        python_interpreter_target = interpreter,
-         requirements_lock = "@rules_fuzzing//fuzzing:requirements.txt",
-         extra_pip_args = ["--require-hashes"],
-     )
-diff --git a/bazel/repositories_extra.bzl b/bazel/repositories_extra.bzl
-index 7fd1dc4095..001de36a16 100644
---- a/bazel/repositories_extra.bzl
-+++ b/bazel/repositories_extra.bzl
-@@ -2,19 +2,11 @@ load("@aspect_bazel_lib//lib:repositories.bzl", "aspect_bazel_lib_dependencies")
- load("@com_github_rules_proto_grpc//:repositories.bzl", "rules_proto_grpc_toolchains")
- load("@emsdk//:deps.bzl", emsdk_deps = "deps")
- load("@proxy_wasm_cpp_host//bazel/cargo/wasmtime:crates.bzl", "wasmtime_fetch_remote_crates")
--load("@rules_python//python:repositories.bzl", "py_repositories", "python_register_toolchains")
-+load("@rules_python//python:repositories.bzl", "py_repositories")
- load("//bazel/external/cargo:crates.bzl", "raze_fetch_remote_crates")
- 
--def _python_minor_version(python_version):
--    return "_".join(python_version.split(".")[:-1])
--
--# Python version for `rules_python`
--PYTHON_VERSION = "3.11.9"
--PYTHON_MINOR_VERSION = _python_minor_version(PYTHON_VERSION)
--
- # Envoy deps that rely on a first stage of dependency loading in envoy_dependencies().
- def envoy_dependencies_extra(
--        python_version = PYTHON_VERSION,
-         ignore_root_user_error = False):
-     emsdk_deps()
-     raze_fetch_remote_crates()
-@@ -22,11 +14,4 @@ def envoy_dependencies_extra(
-     rules_proto_grpc_toolchains()
-     py_repositories()
- 
--    # Registers underscored Python minor version - eg `python3_10`
--    python_register_toolchains(
--        name = "python%s" % _python_minor_version(python_version),
--        python_version = python_version,
--        ignore_root_user_error = ignore_root_user_error,
--    )
--
-     aspect_bazel_lib_dependencies()
--- 
-2.45.1
-
diff --git a/pkgs/servers/http/envoy/0002-nixpkgs-use-system-Go.patch b/pkgs/servers/http/envoy/0002-nixpkgs-use-system-Go.patch
deleted file mode 100644
index bc48b48f7302..000000000000
--- a/pkgs/servers/http/envoy/0002-nixpkgs-use-system-Go.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 06b51e6a0c14e5ad7cfc1dc801561e6e6e1b2014 Mon Sep 17 00:00:00 2001
-From: Paul Meyer <49727155+katexochen@users.noreply.github.com>
-Date: Mon, 22 Apr 2024 11:58:00 +0200
-Subject: [PATCH 2/3] nixpkgs: use system Go
-
-Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
----
- bazel/dependency_imports.bzl | 2 +-
- bazel/repositories.bzl       | 3 ---
- 2 files changed, 1 insertion(+), 4 deletions(-)
-
-diff --git a/bazel/dependency_imports.bzl b/bazel/dependency_imports.bzl
-index 1bf6c54a25..4e55a129e4 100644
---- a/bazel/dependency_imports.bzl
-+++ b/bazel/dependency_imports.bzl
-@@ -18,7 +18,7 @@ load("@rules_rust//rust:defs.bzl", "rust_common")
- load("@rules_rust//rust:repositories.bzl", "rules_rust_dependencies", "rust_register_toolchains", "rust_repository_set")
- 
- # go version for rules_go
--GO_VERSION = "1.20"
-+GO_VERSION = "host"
- 
- JQ_VERSION = "1.7"
- YQ_VERSION = "4.24.4"
-diff --git a/bazel/repositories.bzl b/bazel/repositories.bzl
-index 02f7abd725..aad9adac24 100644
---- a/bazel/repositories.bzl
-+++ b/bazel/repositories.bzl
-@@ -246,9 +246,6 @@ def _go_deps(skip_targets):
-     if "io_bazel_rules_go" not in skip_targets:
-         external_http_archive(
-             name = "io_bazel_rules_go",
--            # TODO(wrowe, sunjayBhatia): remove when Windows RBE supports batch file invocation
--            patch_args = ["-p1"],
--            patches = ["@envoy//bazel:rules_go.patch"],
-         )
-         external_http_archive("bazel_gazelle")
- 
--- 
-2.45.1
-
diff --git a/pkgs/servers/http/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch b/pkgs/servers/http/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
deleted file mode 100644
index ca304f1d817a..000000000000
--- a/pkgs/servers/http/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From 1213bbf5583c6615f719e0acf5f568e08bca5b35 Mon Sep 17 00:00:00 2001
-From: Paul Meyer <49727155+katexochen@users.noreply.github.com>
-Date: Mon, 22 Apr 2024 11:59:22 +0200
-Subject: [PATCH 3/3] nixpkgs: use system C/C++ toolchains
-
-Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
----
- bazel/dependency_imports.bzl | 6 +++++-
- 1 file changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/bazel/dependency_imports.bzl b/bazel/dependency_imports.bzl
-index 4e55a129e4..6c2a5f0d82 100644
---- a/bazel/dependency_imports.bzl
-+++ b/bazel/dependency_imports.bzl
-@@ -24,7 +24,11 @@ JQ_VERSION = "1.7"
- YQ_VERSION = "4.24.4"
- 
- def envoy_dependency_imports(go_version = GO_VERSION, jq_version = JQ_VERSION, yq_version = YQ_VERSION):
--    rules_foreign_cc_dependencies()
-+    rules_foreign_cc_dependencies(
-+        register_default_tools=False,  # no prebuilt toolchains
-+	    register_built_tools=False,  # nor from source
-+	    register_preinstalled_tools=True,  # use host tools (default)
-+    )
-     go_rules_dependencies()
-     go_register_toolchains(go_version)
-     if go_version != "host":
--- 
-2.45.1
-
diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
deleted file mode 100644
index 0b57e3b37b8c..000000000000
--- a/pkgs/servers/http/envoy/default.nix
+++ /dev/null
@@ -1,210 +0,0 @@
-{
-  lib,
-  bazel_6,
-  bazel-gazelle,
-  buildBazelPackage,
-  fetchFromGitHub,
-  stdenv,
-  cmake,
-  gn,
-  go,
-  jdk,
-  ninja,
-  patchelf,
-  python3,
-  linuxHeaders,
-  nixosTests,
-
-  # v8 (upstream default), wavm, wamr, wasmtime, disabled
-  wasmRuntime ? "wamr",
-}:
-
-let
-  srcVer = {
-    # We need the commit hash, since Bazel stamps the build with it.
-    # However, the version string is more useful for end-users.
-    # These are contained in a attrset of their own to make it obvious that
-    # people should update both.
-    version = "1.31.1";
-    rev = "1f44388cee449c9dae8ae34c0b4f09036bcbf560";
-    hash = "sha256-XvlF3hMS2PH87HgFwKoFzxHDYgRjZmxn02L1aLwYOrY=";
-  };
-
-  # these need to be updated for any changes to fetchAttrs
-  depsHash =
-    {
-      x86_64-linux = "sha256-9KXZdSvRfi5mWOSotG//+ljsx64I4bYwzbeQFuCIwDE=";
-      aarch64-linux = "sha256-knrCfUYUL+bYuHSNrNeX3SwoGDf2rLYNXuukEmj4BjA=";
-    }
-    .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
-in
-buildBazelPackage {
-  pname = "envoy";
-  inherit (srcVer) version;
-  bazel = bazel_6;
-  src = fetchFromGitHub {
-    owner = "envoyproxy";
-    repo = "envoy";
-    inherit (srcVer) hash rev;
-
-    postFetch = ''
-      chmod -R +w $out
-      rm $out/.bazelversion
-      echo ${srcVer.rev} > $out/SOURCE_VERSION
-    '';
-  };
-
-  postPatch = ''
-    sed -i 's,#!/usr/bin/env python3,#!${python3}/bin/python,' bazel/foreign_cc/luajit.patch
-    sed -i '/javabase=/d' .bazelrc
-    sed -i '/"-Werror"/d' bazel/envoy_internal.bzl
-  '';
-
-  patches = [
-    # use system Python, not bazel-fetched binary Python
-    ./0001-nixpkgs-use-system-Python.patch
-
-    # use system Go, not bazel-fetched binary Go
-    ./0002-nixpkgs-use-system-Go.patch
-
-    # use system C/C++ tools
-    ./0003-nixpkgs-use-system-C-C-toolchains.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    python3
-    gn
-    go
-    jdk
-    ninja
-    patchelf
-  ];
-
-  buildInputs = [ linuxHeaders ];
-
-  fetchAttrs = {
-    sha256 = depsHash;
-    dontUseCmakeConfigure = true;
-    dontUseGnConfigure = true;
-    preInstall = ''
-      # Strip out the path to the build location (by deleting the comment line).
-      find $bazelOut/external -name requirements.bzl | while read requirements; do
-        sed -i '/# Generated from /d' "$requirements"
-      done
-
-      # Remove references to paths in the Nix store.
-      sed -i \
-        -e 's,${python3},__NIXPYTHON__,' \
-        -e 's,${stdenv.shellPackage},__NIXSHELL__,' \
-        $bazelOut/external/com_github_luajit_luajit/build.py \
-        $bazelOut/external/local_config_sh/BUILD \
-        $bazelOut/external/*_pip3/BUILD.bazel
-
-      rm -r $bazelOut/external/go_sdk
-      rm -r $bazelOut/external/local_jdk
-      rm -r $bazelOut/external/bazel_gazelle_go_repository_tools/bin
-
-      # Remove compiled python
-      find $bazelOut -name '*.pyc' -delete
-
-      # Remove Unix timestamps from go cache.
-      rm -rf $bazelOut/external/bazel_gazelle_go_repository_cache/{gocache,pkg/mod/cache,pkg/sumdb}
-
-      # fix tcmalloc failure https://github.com/envoyproxy/envoy/issues/30838
-      sed -i '/TCMALLOC_GCC_FLAGS = \[/a"-Wno-changes-meaning",' $bazelOut/external/com_github_google_tcmalloc/tcmalloc/copts.bzl
-    '';
-  };
-  buildAttrs = {
-    dontUseCmakeConfigure = true;
-    dontUseGnConfigure = true;
-    dontUseNinjaInstall = true;
-    preConfigure = ''
-      # Make executables work, for the most part.
-      find $bazelOut/external -type f -executable | while read execbin; do
-        file "$execbin" | grep -q ': ELF .*, dynamically linked,' || continue
-        patchelf \
-          --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
-          "$execbin"
-      done
-
-      ln -s ${bazel-gazelle}/bin $bazelOut/external/bazel_gazelle_go_repository_tools/bin
-
-      sed -i 's,#!/usr/bin/env bash,#!${stdenv.shell},' $bazelOut/external/rules_foreign_cc/foreign_cc/private/framework/toolchains/linux_commands.bzl
-
-      # Add paths to Nix store back.
-      sed -i \
-        -e 's,__NIXPYTHON__,${python3},' \
-        -e 's,__NIXSHELL__,${stdenv.shellPackage},' \
-        $bazelOut/external/com_github_luajit_luajit/build.py \
-        $bazelOut/external/local_config_sh/BUILD \
-        $bazelOut/external/*_pip3/BUILD.bazel
-    '';
-    installPhase = ''
-      install -Dm0755 bazel-bin/source/exe/envoy-static $out/bin/envoy
-    '';
-  };
-
-  removeRulesCC = false;
-  removeLocalConfigCc = true;
-  removeLocal = false;
-  bazelTargets = [ "//source/exe:envoy-static" ];
-  bazelBuildFlags =
-    [
-      "-c opt"
-      "--spawn_strategy=standalone"
-      "--noexperimental_strict_action_env"
-      "--cxxopt=-Wno-error"
-      "--linkopt=-Wl,-z,noexecstack"
-
-      # Force use of system Java.
-      "--extra_toolchains=@local_jdk//:all"
-      "--java_runtime_version=local_jdk"
-      "--tool_java_runtime_version=local_jdk"
-
-      # undefined reference to 'grpc_core::*Metadata*::*Memento*
-      #
-      # During linking of the final binary, we see undefined references to grpc_core related symbols.
-      # The missing symbols would be instantiations of a template class from https://github.com/grpc/grpc/blob/v1.59.4/src/core/lib/transport/metadata_batch.h
-      # "ParseMemento" and "MementoToValue" are only implemented for some types
-      # and appear unused and unimplemented for the undefined cases reported by the linker.
-      "--linkopt=-Wl,--unresolved-symbols=ignore-in-object-files"
-
-      "--define=wasm=${wasmRuntime}"
-    ]
-    ++ (lib.optionals stdenv.isAarch64 [
-      # external/com_github_google_tcmalloc/tcmalloc/internal/percpu_tcmalloc.h:611:9: error: expected ':' or '::' before '[' token
-      #   611 |       : [end_ptr] "=&r"(end_ptr), [cpu_id] "=&r"(cpu_id),
-      #       |         ^
-      "--define=tcmalloc=disabled"
-    ]);
-
-  bazelFetchFlags = [
-    "--define=wasm=${wasmRuntime}"
-
-    # https://github.com/bazelbuild/rules_go/issues/3844
-    "--repo_env=GOPROXY=https://proxy.golang.org,direct"
-    "--repo_env=GOSUMDB=sum.golang.org"
-  ];
-
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  passthru.tests = {
-    envoy = nixosTests.envoy;
-    # tested as a core component of Pomerium
-    pomerium = nixosTests.pomerium;
-  };
-
-  meta = with lib; {
-    homepage = "https://envoyproxy.io";
-    changelog = "https://github.com/envoyproxy/envoy/releases/tag/v${version}";
-    description = "Cloud-native edge and service proxy";
-    mainProgram = "envoy";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lukegb ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7af2a949ef06..5ffdf9d60c1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24769,7 +24769,7 @@ with pkgs;
 
   engelsystem = callPackage ../servers/web-apps/engelsystem { };
 
-  envoy = callPackage ../servers/http/envoy {
+  envoy = callPackage ../by-name/en/envoy/package.nix {
     jdk = openjdk11_headless;
     gn = gn1924;
   };
