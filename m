From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_6, bazel_5, bazel_4: add cpp darwin bash set -e workaround
Date: Wed, 15 Nov 2023 13:52:44 +0000
Message-ID: <267670.patch.a71999b276e9@nixpkgs.nixlore.dev>
In-Reply-To: <267670@nixpkgs.nixlore.dev>
References: <267670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267670/commits/a71999b276e9be9073b694ae85d74fe6c8b4fc46
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submitting upstream here
https://github.com/bazelbuild/bazel/pull/20212

Looks like with some bash versions and under some conditions
sub-shell would propagate errors to parent shell under `set -e`
even though it shouldn't.

https://hydra.nixos.org/build/240805256/nixlog/1
https://hydra.nixos.org/build/240805170/nixlog/2

Was able to reproduce the Hydra issue on `x86_64-darwin` with `bazel_6`,
but not with `aarch64-darwin` having same numeric bash version.

ZHF: #265948
---
 .../build-managers/bazel/bazel_4/default.nix    |  3 +++
 .../build-managers/bazel/bazel_5/default.nix    |  3 +++
 .../build-managers/bazel/bazel_6/default.nix    |  3 +++
 .../bazel/bazel_cpp_darwin_bash_set_e.patch     | 17 +++++++++++++++++
 4 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/bazel/bazel_cpp_darwin_bash_set_e.patch

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
index 652e7e32bc50..5a7965c113a6 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
@@ -204,6 +204,9 @@ stdenv.mkDerivation rec {
   inherit src;
   inherit sourceRoot;
   patches = [
+    # Fix "set -e" handling of some bash versions on darwin cpp targets
+    ../bazel_cpp_darwin_bash_set_e.patch
+
     # On Darwin, the last argument to gcc is coming up as an empty string. i.e: ''
     # This is breaking the build of any C target. This patch removes the last
     # argument if it's found to be an empty string.
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
index 8382f9d4be35..c26a7d5e507b 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
@@ -166,6 +166,9 @@ stdenv.mkDerivation rec {
   inherit src;
   inherit sourceRoot;
   patches = [
+    # Fix "set -e" handling of some bash versions on darwin cpp targets
+    ../bazel_cpp_darwin_bash_set_e.patch
+
     # On Darwin, the last argument to gcc is coming up as an empty string. i.e: ''
     # This is breaking the build of any C target. This patch removes the last
     # argument if it's found to be an empty string.
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
index 35f1c9980b4d..67e422600cd6 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
@@ -187,6 +187,9 @@ stdenv.mkDerivation rec {
   inherit src;
   inherit sourceRoot;
   patches = [
+    # Fix "set -e" handling of some bash versions on darwin cpp targets
+    ../bazel_cpp_darwin_bash_set_e.patch
+
     # Force usage of the _non_ prebuilt java toolchain.
     # the prebuilt one does not work in nix world.
     ./java_toolchain.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_cpp_darwin_bash_set_e.patch b/pkgs/development/tools/build-managers/bazel/bazel_cpp_darwin_bash_set_e.patch
new file mode 100644
index 000000000000..472eac7bd2be
--- /dev/null
+++ b/pkgs/development/tools/build-managers/bazel/bazel_cpp_darwin_bash_set_e.patch
@@ -0,0 +1,17 @@
+diff --git a/tools/cpp/osx_cc_wrapper.sh.tpl b/tools/cpp/osx_cc_wrapper.sh.tpl
+index 8264090c29..6e38c9df50 100644
+--- a/tools/cpp/osx_cc_wrapper.sh.tpl
++++ b/tools/cpp/osx_cc_wrapper.sh.tpl
+@@ -80,10 +80,10 @@ function get_library_path() {
+ # and multi-level symlinks.
+ function get_realpath() {
+     local previous="$1"
+-    local next=$(readlink "${previous}")
++    local next=$(readlink "${previous}" || true)
+     while [ -n "${next}" ]; do
+         previous="${next}"
+-        next=$(readlink "${previous}")
++        next=$(readlink "${previous}" || true)
+     done
+     echo "${previous}"
+ }
