From: "Nathan Regner" <nathanregner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildGraalvmNativeImage: fix build on darwin-x86_64
Date: Thu, 02 Jan 2025 21:34:07 +0000
Message-ID: <370386.patch.32ee3ce1dcca@nixpkgs.nixlore.dev>
In-Reply-To: <370386@nixpkgs.nixlore.dev>
References: <370386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370386/commits/32ee3ce1dcca33f7be4bbf0268cc48e6001195f1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 551230b7a99d557f45a76158c4abbcc307db7ad5)
---
 .../build-support/build-graalvm-native-image/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
index e1e4df52f02a..45680a42e9ed 100644
--- a/pkgs/build-support/build-graalvm-native-image/default.nix
+++ b/pkgs/build-support/build-graalvm-native-image/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  apple-sdk_11,
+  darwinMinVersionHook,
   glibcLocales,
   # The GraalVM derivation to use
   graalvmDrv,
@@ -33,6 +35,8 @@ let
   extraArgs = builtins.removeAttrs args [
     "lib"
     "stdenv"
+    "apple-sdk_11"
+    "darwinMinVersionHook"
     "glibcLocales"
     "jar"
     "dontUnpack"
@@ -56,6 +60,11 @@ stdenv.mkDerivation (
       removeReferencesTo
     ];
 
+    buildInputs = lib.optionals (stdenv.hostPlatform.isDarwin) [
+      apple-sdk_11
+      (darwinMinVersionHook "11.0")
+    ];
+
     nativeImageBuildArgs = nativeImageBuildArgs ++ extraNativeImageBuildArgs ++ [ graalvmXmx ];
 
     buildPhase =
