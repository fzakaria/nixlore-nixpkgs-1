From: "TomatoCream" <dingfengwong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] update aeron-cpp to latest
Date: Sat, 18 Jan 2025 15:17:35 +0000
Message-ID: <374826.patch.18c955999450@nixpkgs.nixlore.dev>
In-Reply-To: <374826@nixpkgs.nixlore.dev>
References: <374826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374826/commits/18c9559994503fb34ed0d859726ecb61f177c5b2
X-GitHub-Login: TomatoCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron-cpp/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index 4504ed3d2781..d9863b75e6ea 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -4,7 +4,8 @@
   cmake,
   fetchFromGitHub,
   fetchMavenArtifact,
-  jdk11,
+  jdk ? jdk17,
+  jdk17,
   lib,
   libbsd,
   libuuid,
@@ -12,19 +13,20 @@
   patchelf,
   stdenv,
   zlib,
+  ninja,
 }:
 
 let
   version = aeron.version;
 
-  sbeAll_1_31_1 = fetchMavenArtifact {
+  sbeAll_1_34_1 = fetchMavenArtifact {
     groupId = "uk.co.real-logic";
-    version = "1.31.1";
+    version = "1.34.1";
     artifactId = "sbe-all";
-    hash = "sha512-Ypsk8PbShFOxm49u1L+TTuApaW6ECTSee+hHEhmY/jNi5AymHXBWwDMBMkzC25aowiHLJS5EnzLk6hu9Lea93Q==";
+    hash = "sha512-Z0zBQrrqJSjfkUADhIANskIUb+FgOto5kr1+Y3Lw9RhSAxslaP+NdB705RdITC/kq7qTMlUstc2xM797dE/6BA==";
   };
 
-  sbeAll = sbeAll_1_31_1;
+  sbeAll = sbeAll_1_34_1;
 
 in
 
@@ -56,8 +58,9 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoPatchelfHook
     cmake
-    jdk11
+    jdk
     makeWrapper
+    ninja
     patchelf
   ];
 
@@ -68,7 +71,7 @@ stdenv.mkDerivation {
     (
       cd cppbuild/Release
       cmake \
-        -G "CodeBlocks - Unix Makefiles" \
+        -G Ninja \
         -DCMAKE_BUILD_TYPE=Release \
         -DAERON_TESTS=OFF \
         -DAERON_SYSTEM_TESTS=OFF \
@@ -88,8 +91,7 @@ stdenv.mkDerivation {
     mkdir --parents aeron-all/build/libs
     (
       cd cppbuild/Release
-
-      make -j $NIX_BUILD_CORES \
+      ninja -j $NIX_BUILD_CORES \
         aeron \
         aeron_archive_client \
         aeron_client_shared \
@@ -97,8 +99,7 @@ stdenv.mkDerivation {
         aeron_client \
         aeron_driver_static \
         aeronmd
-
-      make install
+      ninja install
     )
 
     runHook postBuild
@@ -109,7 +110,7 @@ stdenv.mkDerivation {
 
     mkdir --parents "$out"
     cp --archive --verbose --target-directory="$out" install/*
-
+    
     runHook postInstall
   '';
 
