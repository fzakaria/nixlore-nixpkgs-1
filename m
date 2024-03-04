From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert previous changes
Date: Mon, 04 Mar 2024 17:36:00 +0000
Message-ID: <293301.patch.5024675c9848@nixpkgs.nixlore.dev>
In-Reply-To: <293301@nixpkgs.nixlore.dev>
References: <293301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293301/commits/5024675c984847e938ecaef8290790e75a6d3bf4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/monado/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
index 1e1b0fc12e98..8066982acaff 100644
--- a/pkgs/applications/graphics/monado/default.nix
+++ b/pkgs/applications/graphics/monado/default.nix
@@ -76,12 +76,9 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    clang
     cmake
     doxygen
     glslang
-    gradle
-    ninja
     pkg-config
     python3
   ];
@@ -152,9 +149,12 @@ stdenv.mkDerivation {
   ];
 
   passthru.devTools = [
+    clang
     cmake-format
     git
+    gradle
     gradle-completion
+    ninja
   ];
 
   passthru.tests = {
