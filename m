From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bear: fix cross compilation, set strictDeps
Date: Thu, 28 Nov 2024 16:01:31 +0000
Message-ID: <359880.patch.542b211fa736@nixpkgs.nixlore.dev>
In-Reply-To: <359880@nixpkgs.nixlore.dev>
References: <359880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359880/commits/542b211fa736e6b6f296eb1e5a555d103626bfc4
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bear/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
index 01d7560b9302..32fe7f95435d 100644
--- a/pkgs/by-name/be/bear/package.nix
+++ b/pkgs/by-name/be/bear/package.nix
@@ -31,10 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pwdjytP+kmTwozRl1Gd0jUqRs3wfvcYPqiQvVwa6s9c=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     ninja
     pkg-config
+    grpc
+    protobuf
   ];
 
   buildInputs = [
@@ -72,8 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     # CMAKE_INSTALL_{BIN,LIB}DIR, which breaks if these are absolute paths.
     "-DCMAKE_INSTALL_BINDIR=bin"
     "-DCMAKE_INSTALL_LIBDIR=lib"
-    (lib.cmakeBool "ENABLE_UNIT_TESTS" finalAttrs.doCheck)
-    (lib.cmakeBool "ENABLE_FUNC_TESTS" finalAttrs.doCheck)
+    (lib.cmakeBool "ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "ENABLE_FUNC_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   checkTarget = lib.concatStringsSep " " [
