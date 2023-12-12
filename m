From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bazel_6: Fix bootstrapping bazel with bzlmod lock file support
Date: Tue, 12 Dec 2023 15:19:35 +0000
Message-ID: <273774.patch.b75fc95cbcf1@nixpkgs.nixlore.dev>
In-Reply-To: <273774@nixpkgs.nixlore.dev>
References: <273774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273774/commits/b75fc95cbcf14aaa3ea2359b15383dab91cc7862
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works around an issue with bootstrapping bazel from scratch, see
https://github.com/bazelbuild/bazel/issues/20501

Fixes #273500
---
 .../bazel/bazel_6/bootstrap.patch             | 35 +++++++++++++++++++
 .../build-managers/bazel/bazel_6/default.nix  | 11 ++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/bootstrap.patch

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/bootstrap.patch b/pkgs/development/tools/build-managers/bazel/bazel_6/bootstrap.patch
new file mode 100644
index 000000000000..1a92e6575926
--- /dev/null
+++ b/pkgs/development/tools/build-managers/bazel/bazel_6/bootstrap.patch
@@ -0,0 +1,35 @@
+diff --git a/src/java_tools/buildjar/java/com/google/devtools/build/buildjar/BUILD b/src/java_tools/buildjar/java/com/google/devtools/build/buildjar/BUILD
+index 4ec5588541..18dbec994c 100644
+--- a/src/java_tools/buildjar/java/com/google/devtools/build/buildjar/BUILD
++++ b/src/java_tools/buildjar/java/com/google/devtools/build/buildjar/BUILD
+@@ -1,5 +1,5 @@
+-load("@rules_java//java:defs.bzl", "java_binary", "java_library")
+ load("//tools/build_rules:java_rules_skylark.bzl", "bootstrap_java_binary", "bootstrap_java_library")
++load("@rules_java//java:defs.bzl", "java_binary", "java_library")
+ 
+ # Description:
+ #   The Java library builders, which are used by Bazel to compile Java
+@@ -170,7 +170,6 @@ bootstrap_java_library(
+     name = "starlark-deps",
+     srcs = ["//:bootstrap-derived-java-srcs"],
+     jars = [
+-        "//third_party:auto_value-jars",
+         "//:bootstrap-derived-java-jars",
+         "//third_party:bootstrap_guava_and_error_prone-jars",
+         "//third_party:jsr305-jars",
+@@ -178,6 +177,7 @@ bootstrap_java_library(
+         "//third_party/grpc-java:bootstrap-grpc-jars",
+         "//third_party:tomcat_annotations_api-jars",
+     ],
++    neverlink_jars = ["//third_party:auto_value-jars"],
+     tags = ["manual"],
+ )
+ 
+@@ -209,6 +209,7 @@ bootstrap_java_binary(
+         "javac/WerrorCustomOption.java",
+     ],
+     main_class = "com.google.devtools.build.buildjar.VanillaJavaBuilder",
++    neverlink_jars = ["//third_party:auto_value-jars"],
+     tags = ["manual"],
+     deps = [
+         ":starlark-deps",
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
index a32c2fc536b6..6e11eb0589d5 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
@@ -199,6 +199,9 @@ stdenv.mkDerivation rec {
   inherit src;
   inherit sourceRoot;
   patches = [
+    # fixes bootstrapping issue https://github.com/bazelbuild/bazel/issues/20501
+    ./bootstrap.patch
+
     # upb definition inside bazel sets its own copts that take precedence
     # over flags we set externally, so need to patch them at the source
     ./upb-clang16.patch
@@ -593,6 +596,7 @@ stdenv.mkDerivation rec {
     # executable name, version checks should work fine
     export EMBED_LABEL="${version}- (@non-git)"
     ${bash}/bin/bash ./bazel_src/compile.sh
+
     ./bazel_src/scripts/generate_bash_completion.sh \
         --bazel=./bazel_src/output/bazel \
         --output=./bazel_src/output/bazel-complete.bash \
@@ -686,6 +690,13 @@ stdenv.mkDerivation rec {
     # second call succeeds because it defers to $out/bin/bazel-{version}-{os_arch}
     hello_test
 
+    ## Test that the GSON serialisation files are present
+    gson_classes=$(unzip -l $($out/bin/bazel info install_base)/A-server.jar | grep -F -c GsonTypeAdapter.class)
+    if [ "$gson_classes" -lt 10 ]; then
+      echo "Missing GsonTypeAdapter classes in A-server.jar. Lockfile generation will not work"
+      exit 1
+    fi
+
     runHook postInstall
   '';
 
