From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] thrift: fix cross
Date: Sun, 17 Mar 2024 21:59:38 +0000
Message-ID: <296770.patch.cec2a9a9f59e@nixpkgs.nixlore.dev>
In-Reply-To: <296770@nixpkgs.nixlore.dev>
References: <296770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296770/commits/cec2a9a9f59e3e92a660c46ba5cf0a48fa43b002
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrift/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 2686aa181b18..c638b6bd3d1e 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -9,6 +9,7 @@
 , cmake
 , pkg-config
 , bison
+, pkgsBuildHost
 , flex
 , glibcLocales
 , nix-update-script
@@ -27,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cwFTcaNHq8/JJcQxWSelwAGOLvZHoMmjGV3HBumgcWo=";
   };
 
+  strictDeps = true;
+
   # Workaround to make the Python wrapper not drop this package:
   # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }
   pythonPath = [];
@@ -36,17 +39,15 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     flex
     pkg-config
-    python3
-    python3.pkgs.setuptools
+    (python3.pythonOnBuildForHost.withPackages (ps: [
+      ps.setuptools
+      ps.tornado
+      ps.twisted
+    ]))
   ];
 
   buildInputs = [
     boost
-  ] ++ lib.optionals (!static) [
-    (python3.withPackages (ps: [
-      ps.tornado
-      ps.twisted
-    ]))
   ];
 
   propagatedBuildInputs = [
@@ -77,16 +78,13 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_JAVASCRIPT" false)
     (lib.cmakeBool "BUILD_NODEJS" false)
-
-    # FIXME: Fails to link in static mode with undefined reference to
-    # `boost::unit_test::unit_test_main(bool (*)(), int, char**)'
-    (lib.cmakeBool "BUILD_TESTING" (!static))
     (lib.cmakeBool "WITH_STATIC_LIB" static)
+    (lib.cmakeBool "Boost_USE_STATIC_LIBS" static)
     (lib.cmakeBool "OPENSSL_USE_STATIC_LIBS" static)
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DTHRIFT_COMPILER=${pkgsBuildHost.thrift}/bin/thrift"
   ];
 
-  doCheck = !static;
-
   nativeCheckInputs = [
     glibcLocales
   ];
