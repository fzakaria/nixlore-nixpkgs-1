From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Thu, 08 May 2025 13:40:22 +0000
Message-ID: <404324.c2863111720@nixpkgs.nixlore.dev>
In-Reply-To: <404324@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#issuecomment-2863111720
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem I found is that the current version of KGP they use in `libs.versions.toml`, `2.0.21`, [does *not* know what JDK 23 is](https://github.com/JetBrains/kotlin/blob/v2.0.21/libraries/tools/kotlin-gradle-compiler-types/src/generated/kotlin/org/jetbrains/kotlin/gradle/dsl/JvmTarget.kt). So using GraalVM 23 as JDK target doesn't seem possible as of now.

FWIW I can get it building with the following patch:

default-openjdk-graalvm-23.patch
```patch
diff --git i/pkgs/by-name/pk/pkl/package.nix w/pkgs/by-name/pk/pkl/package.nix
index da54a38d7fad..12d08ba2d469 100644
--- i/pkgs/by-name/pk/pkl/package.nix
+++ w/pkgs/by-name/pk/pkl/package.nix
@@ -3,18 +3,21 @@
   lib,
   fetchFromGitHub,
   gradle,
-  temurin-bin-21,
   kotlin,
   nix-update-script,
   replaceVars,
   makeWrapper,
   graalvmPackages,
+  openjdk,
   buildNative ? true,
 }:
 let
-  jdk = temurin-bin-21;
+  jdk = openjdk;
+  jdkMajorVersion = lib.versions.major jdk.version;
+  graalvmDir = graalvmPackages.graalvm-oracle_23;
   gradleOverlay = gradle.override { java = jdk; };
   kotlinOverlay = kotlin.override { jre = jdk; };
+
   binaries = {
     aarch64-darwin = "pkl-macos-aarch64";
     aarch64-linux = "pkl-linux-aarch64";
@@ -54,14 +57,24 @@ stdenv.mkDerivation (finalAttrs: {
     ++ (
       if nativeBuild then
         [
-          (replaceVars ./use_nix_graalvm_instead_of_download.patch {
-            graalvmDir = graalvmPackages.graalvm-ce;
-          })
+          (replaceVars ./use_nix_graalvm_instead_of_download.patch { inherit graalvmDir; })
         ]
       else
         [ ]
     );
 
+  postPatch = ''
+    substituteInPlace buildSrc/build.gradle.kts \
+      --replace-fail "vendor = JvmVendorSpec.ADOPTIUM" "" \
+      --replace-fail "toolchainVersion = 21" "toolchainVersion = ${jdkMajorVersion}"
+
+    substituteInPlace buildSrc/src/main/kotlin/pklJavaLibrary.gradle.kts \
+      --replace-fail "vendor = info.jdkVendor" ""
+
+    substituteInPlace buildSrc/src/main/kotlin/BuildInfo.kt \
+      --replace-fail "vendor.set(jdkVendor)" ""
+  '';
+
   nativeBuildInputs = [
     gradleOverlay
     jdk

```
