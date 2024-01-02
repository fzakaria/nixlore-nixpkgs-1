From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/40] bazel_7: Simplify callBazelTest
Date: Tue, 02 Jan 2024 08:19:54 +0000
Message-ID: <278226.patch.5dd02baee94c@nixpkgs.nixlore.dev>
In-Reply-To: <278226@nixpkgs.nixlore.dev>
References: <278226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278226/commits/5dd02baee94c361ebfb51e9aaf064af27494be21
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0a1a73c4157e99ecdea6ca419d55aa3c37cf292)
---
 .../tools/build-managers/bazel/bazel_7/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 5f5e3b6c401c..450c00239c14 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -9,6 +9,7 @@
 , runCommandCC
 , makeWrapper
 , recurseIntoAttrs
+, newScope
   # this package (through the fixpoint glass)
 , bazel_self
 , lr
@@ -352,9 +353,9 @@ stdenv.mkDerivation rec {
         hash = "sha256-DaPKp7Sn5uvfZRjdDx6grot3g3B7trqCyL0TRIdwg98=";
       };
 
-      callBazelTest = lib.callPackageWith {
-        inherit runLocal bazelTest bazel-examples lib writeText darwin runtimeShell stdenv writeScript jdk11_headless openjdk8 fetchFromGitHub fetchurl ripgrep unzip jdk17_headless Foundation;
-        inherit distDir;
+      callBazelTest = newScope {
+        inherit runLocal bazelTest bazel-examples distDir;
+        inherit Foundation;
         extraBazelArgs = ''
           --repository_cache=${repoCache} \
           --repo_env=JAVA_HOME=${runJdk}${if isDarwin then "/zulu-17.jdk/Contents/Home" else "/lib/openjdk"} \
