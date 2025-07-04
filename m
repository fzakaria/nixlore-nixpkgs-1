From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kdePackages.qt3d: unvendor assimp
Date: Fri, 04 Jul 2025 09:30:22 +0000
Message-ID: <422357.patch.521e3e5eca0d@nixpkgs.nixlore.dev>
In-Reply-To: <422357@nixpkgs.nixlore.dev>
References: <422357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422357/commits/521e3e5eca0d2f076fb4472ef5a36011b1a15559
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qt3d.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qt3d.nix b/pkgs/development/libraries/qt-6/modules/qt3d.nix
index 4260bf3979a4..8963b75a5811 100644
--- a/pkgs/development/libraries/qt-6/modules/qt3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qt3d.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   qtModule,
   qtbase,
   qtdeclarative,
@@ -8,10 +9,23 @@
 
 qtModule {
   pname = "qt3d";
+
+  # make absolutely sure the vendored assimp is not used
+  # patch cmake to accept assimp 6.x versions
+  postPatch = ''
+    rm -rf src/3rdparty/assimp/src
+    substituteInPlace src/core/configure.cmake --replace-fail "WrapQt3DAssimp 5" "WrapQt3DAssimp 6"
+  '';
+
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
     qtmultimedia
     assimp
   ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "FEATURE_qt3d_system_assimp" true) # use nix assimp
+    (lib.cmakeBool "TEST_assimp" true) # required for internal cmake asserts
+  ];
 }
