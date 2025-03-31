From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ray: init at 2.44.1
Date: Mon, 31 Mar 2025 13:03:42 +0000
Message-ID: <394916.patch.d1db39ad65f8@nixpkgs.nixlore.dev>
In-Reply-To: <394916@nixpkgs.nixlore.dev>
References: <394916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394916/commits/d1db39ad65f82da9a1729dc81e29f27522db8c33
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ray/package.nix  | 59 ++++++++++++++++++++++++++++++++
 pkgs/by-name/ra/ray/python.patch | 59 ++++++++++++++++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/ra/ray/package.nix
 create mode 100644 pkgs/by-name/ra/ray/python.patch

diff --git a/pkgs/by-name/ra/ray/package.nix b/pkgs/by-name/ra/ray/package.nix
new file mode 100644
index 000000000000..f339fd0956eb
--- /dev/null
+++ b/pkgs/by-name/ra/ray/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildBazelPackage,
+  bazel_6,
+  gitMinimal,
+  # breakpointHook,
+  nix-update-script,
+}:
+
+buildBazelPackage rec {
+  pname = "ray";
+  version = "2.44.1";
+
+  src = fetchFromGitHub {
+    owner = "ray-project";
+    repo = "ray";
+    rev = "ray-${version}";
+    hash = "sha256-AwCa+RJTLZz7cGkg3g1Gwaldy6VPrXfleBr/ELmjq90=";
+  };
+
+  patches = [
+    ./python.patch
+  ];
+
+  bazel = bazel_6;
+
+  removeRulesCC = false;
+
+  bazelTargets = [ "//cpp:ray_cpp_pkg" ];
+
+  fetchAttrs = {
+    nativeBuildInputs = [ gitMinimal ];
+    hash = "sha256-HaUAIOtNbfmwy4I8BT5gAsRzMnF8x5a+N9GvzUZkL5g=";
+  };
+
+  buildAttrs = {
+    installPhase = ''
+      runHook preInstall
+
+      cp -r python/ray/cpp "$out"
+
+      runHook postInstall
+    '';
+    env.NIX_CFLAGS_COMPILE = "-Wno-error=dangling-reference";
+  };
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Unified framework for scaling AI and Python applications";
+    homepage = "https://github.com/ray-project/ray";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ra/ray/python.patch b/pkgs/by-name/ra/ray/python.patch
new file mode 100644
index 000000000000..56ed0343abe9
--- /dev/null
+++ b/pkgs/by-name/ra/ray/python.patch
@@ -0,0 +1,59 @@
+-- /dev/null
+++ b/pkgs/by-name/ra/ray/python.patch
+@ -0,0 +1,56 @@
+diff --git a/BUILD.bazel b/BUILD.bazel
+index 1d23160b..bfeb70a0 100644
+--- a/BUILD.bazel
++++ b/BUILD.bazel
+@@ -11,7 +11,6 @@ load("@com_github_google_flatbuffers//:build_defs.bzl", "flatbuffer_cc_library")
+ load("@com_github_grpc_grpc//bazel:cc_grpc_library.bzl", "cc_grpc_library")
+ load("@com_github_grpc_grpc//bazel:cython_library.bzl", "pyx_library")
+ load("@hedron_compile_commands//:refresh_compile_commands.bzl", "refresh_compile_commands")
+-load("@python3_9//:defs.bzl", python39 = "interpreter")
+ load("@rules_cc//cc:defs.bzl", "cc_proto_library")
+ load("@rules_proto//proto:defs.bzl", "proto_library")
+ load("@rules_python//python:defs.bzl", "py_library", "py_runtime", "py_runtime_pair")
+@@ -25,7 +24,6 @@ package(
+
+ py_runtime(
+     name = "python3_runtime",
+-    interpreter = python39,
+     python_version = "PY3",
+     visibility = ["//visibility:private"],
+ )
+diff --git a/WORKSPACE b/WORKSPACE
+index 7aa6899a..c977191a 100644
+--- a/WORKSPACE
++++ b/WORKSPACE
+@@ -44,31 +44,12 @@ http_archive(
+     url = "https://github.com/bazelbuild/rules_python/releases/download/0.31.0/rules_python-0.31.0.tar.gz",
+ )
+
+-load("@rules_python//python:repositories.bzl", "python_register_toolchains")
+-
+-python_register_toolchains(
+-    name = "python3_9",
+-    python_version = "3.9",
+-    register_toolchains = False,
+-)
+-
+-load("@python3_9//:defs.bzl", python39 = "interpreter")
+ load("@rules_python//python/pip_install:repositories.bzl", "pip_install_dependencies")
+
+ pip_install_dependencies()
+
+ load("@rules_python//python:pip.bzl", "pip_parse")
+
+-pip_parse(
+-    name = "py_deps_buildkite",
+-    python_interpreter_target = python39,
+-    requirements_lock = "//release:requirements_buildkite.txt",
+-)
+-
+-load("@py_deps_buildkite//:requirements.bzl", install_py_deps_buildkite = "install_deps")
+-
+-install_py_deps_buildkite()
+-
+ register_toolchains("//:python_toolchain")
+
+ register_execution_platforms(
