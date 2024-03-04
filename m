From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Move to passthru.devTools
Date: Mon, 04 Mar 2024 17:35:58 +0000
Message-ID: <293301.patch.c0221f7a01df@nixpkgs.nixlore.dev>
In-Reply-To: <293301@nixpkgs.nixlore.dev>
References: <293301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293301/commits/c0221f7a01df66bddf1734fef38069a070246cde
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/monado/default.nix | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
index 7de0e5358cb7..8066982acaff 100644
--- a/pkgs/applications/graphics/monado/default.nix
+++ b/pkgs/applications/graphics/monado/default.nix
@@ -2,16 +2,10 @@
 , stdenv
 , fetchFromGitLab
 , writeText
-, clang
 , cmake
-, cmake-format
 , cjson
 , doxygen
-, git
 , glslang
-, gradle
-, gradle-completion
-, ninja
 , pkg-config
 , python3
 , SDL2
@@ -55,6 +49,12 @@
 , libdrm
 , zlib
 , zstd
+, clang
+, cmake-format
+, git
+, gradle
+, gradle-completion
+, ninja
 , nixosTests
 # Set as 'false' to build monado without service support, i.e. allow VR
 # applications linking against libopenxr_monado.so to use OpenXR standalone
@@ -76,15 +76,9 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    clang
     cmake
-    cmake-format
     doxygen
-    git
     glslang
-    gradle
-    gradle-completion
-    ninja
     pkg-config
     python3
   ];
@@ -154,6 +148,15 @@ stdenv.mkDerivation {
     ./force-enable-steamvr_lh.patch
   ];
 
+  passthru.devTools = [
+    clang
+    cmake-format
+    git
+    gradle
+    gradle-completion
+    ninja
+  ];
+
   passthru.tests = {
     basic-service = nixosTests.monado;
   };
