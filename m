From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/71] firestarter: refactor to make better use of lib
Date: Tue, 23 Apr 2024 03:55:15 +0000
Message-ID: <306172.patch.4d6eb2f60d72@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/4d6eb2f60d72c60156c9a7e3829db27646d6ee0a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/firestarter/default.nix | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
index 79fd1abd6b4b..6e8bdc1c2900 100644
--- a/pkgs/applications/misc/firestarter/default.nix
+++ b/pkgs/applications/misc/firestarter/default.nix
@@ -13,6 +13,9 @@
 }:
 
 let
+  inherit (lib.lists) optionals;
+  inherit (lib.strings) cmakeBool cmakeFeature optionalString;
+  inherit (lib.versions) majorMinor;
   inherit (cudaPackages) cudatoolkit;
 
   hwloc = stdenv.mkDerivation (finalAttrs: {
@@ -20,7 +23,7 @@ let
     version = "2.2.0";
 
     src = fetchzip {
-      url = "https://download.open-mpi.org/release/hwloc/v${lib.versions.majorMinor finalAttrs.version}/hwloc-${finalAttrs.version}.tar.gz";
+      url = "https://download.open-mpi.org/release/hwloc/v${majorMinor finalAttrs.version}/hwloc-${finalAttrs.version}.tar.gz";
       sha256 = "1ibw14h9ppg8z3mmkwys8vp699n85kymdz20smjd2iq9b67y80b6";
     };
 
@@ -66,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     git
     pkg-config
-  ] ++ lib.optionals withCuda [
+  ] ++ optionals withCuda [
     autoAddDriverRunpath
   ];
 
@@ -75,22 +78,22 @@ stdenv.mkDerivation (finalAttrs: {
   else
     [ glibc.static ]);
 
-  NIX_LDFLAGS = lib.optionals withCuda [
+  NIX_LDFLAGS = optionals withCuda [
     "-L${cudatoolkit}/lib/stubs"
   ];
 
   cmakeFlags = [
-    "-DFIRESTARTER_BUILD_HWLOC=OFF"
-    "-DCMAKE_C_COMPILER_WORKS=1"
-    "-DCMAKE_CXX_COMPILER_WORKS=1"
-  ] ++ lib.optionals withCuda [
-    "-DFIRESTARTER_BUILD_TYPE=FIRESTARTER_CUDA"
+    (cmakeBool "FIRESTARTER_BUILD_HWLOC" false)
+    (cmakeBool "CMAKE_C_COMPILER_WORKS" true)
+    (cmakeBool "CMAKE_CXX_COMPILER_WORKS" true)
+  ] ++ optionals withCuda [
+    (cmakeFeature "FIRESTARTER_BUILD_TYPE" "FIRESTARTER_CUDA")
   ];
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
-    cp src/FIRESTARTER${lib.optionalString withCuda "_CUDA"} $out/bin/
+    cp src/FIRESTARTER${optionalString withCuda "_CUDA"} $out/bin/
     runHook postInstall
   '';
 
