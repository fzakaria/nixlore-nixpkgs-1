From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/40] bazel_7: Cleanup patchPhase
Date: Tue, 02 Jan 2024 08:20:02 +0000
Message-ID: <278226.patch.ad05dbfaf813@nixpkgs.nixlore.dev>
In-Reply-To: <278226@nixpkgs.nixlore.dev>
References: <278226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278226/commits/ad05dbfaf81362d6faa3b81a69815b887f296853
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 229bce1095a9563455e82d9f84241b18b2e5cf06)
---
 .../build-managers/bazel/bazel_7/default.nix  | 26 -------------------
 1 file changed, 26 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 97fee3a5e329..f9a135ff0e13 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -175,18 +175,6 @@ stdenv.mkDerivation rec {
   inherit sourceRoot;
 
   patches = [
-    # TODO: Make GSON work,
-    # In particular, our bazel build cannot emit MODULE.bazel.lock
-    # it only produces an empty json object `{ }`.
-    ./serialize_nulls.patch
-
-    # --extra_toolchains defined later should come before the ones defined earlier.
-    # As-is, this patch also inverts the order of extra_toolchains lists, but it's just a hack
-    ./extra_toolchains_precedence.patch
-
-    #./toolchain_better_debug.patch
-    ./toolchain_group_debug.patch
-
     # Remote java toolchains do not work on NixOS because they download binaries,
     # so we need to use the @local_jdk//:jdk
     # It could in theory be done by registering @local_jdk//:all toolchains,
@@ -395,11 +383,6 @@ stdenv.mkDerivation rec {
           -e "/bazel_build /a\  --java_runtime_version=local_jdk \\\\" \
           -e "/bazel_build /a\  --extra_toolchains=@bazel_tools//tools/jdk:all \\\\" \
 
-          #-e "/bazel_build /a\  --action_env=NIX_CFLAGS_COMPILE=\"$NIX_CFLAGS_COMPILE\" \\\\" \
-          #-e "/bazel_build /a\  --action_env=NIX_LDFLAGS=\"$NIX_LDFLAGS\" \\\\" \
-          #-e "/bazel_build /a\  --host_action_env=NIX_CFLAGS_COMPILE=\"$NIX_CFLAGS_COMPILE\" \\\\" \
-          #-e "/bazel_build /a\  --host_action_env=NIX_LDFLAGS=\"$NIX_LDFLAGS\" \\\\" \
-
         # Also build parser_deploy.jar with bootstrap bazel
         # TODO: Turn into a proper patch
         sedVerbose compile.sh \
@@ -507,15 +490,6 @@ stdenv.mkDerivation rec {
         --bazel=./bazel_src/output/bazel \
         --output=./bazel_src/output/bazel-complete.fish
 
-    #echo "Stage 3 - Generate parser_deploy.jar"
-    # XXX: for now, build in the patched compile.sh script to get all the args right.
-    ## need to change directory for bazel to find the workspace
-    #cd ./bazel_src
-    ## build execlog tooling
-    #export HOME=$(mktemp -d)
-    #./output/bazel build src/tools/execlog:parser_deploy.jar
-    #cd -
-
     runHook postBuild
   '';
 
