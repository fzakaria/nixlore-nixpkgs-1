From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardugotools: 0.6.0 -> 0.6.1
Date: Thu, 08 Aug 2024 09:26:18 +0000
Message-ID: <333193.patch.63ac89e63a8a@nixpkgs.nixlore.dev>
In-Reply-To: <333193@nixpkgs.nixlore.dev>
References: <333193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333193/commits/63ac89e63a8a6ec2607680aed33adc9aca699386
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ardugotools/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/ardugotools/package.nix b/pkgs/by-name/ar/ardugotools/package.nix
index 833984c9408d..16191343ab64 100644
--- a/pkgs/by-name/ar/ardugotools/package.nix
+++ b/pkgs/by-name/ar/ardugotools/package.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  version = "0.6.0";
+  version = "0.6.1";
 in
 buildGoModule {
   pname = "ardugotools";
@@ -14,12 +14,23 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "randomouscrap98";
     repo = "ardugotools";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-lYpUb+AiQrcrBGBvnOwzDC4aX1F8o21DUnad56qb7zo=";
+    rev = "v${version}";
+    hash = "sha256-SqeUcYa8XscwaJaCSIoZ9lEtRJ0hN01XJDyCJFX2dTc=";
   };
 
   vendorHash = "sha256-Z9ObsS+GwVsz6ZlXCgN0WlShHzbmx4WLa/1/XLSSAAs=";
 
+  checkFlags =
+    let
+      # Skip tests referencing a non-existing file
+      skippedTests = [
+        "TestRunLuaFlashcartGenerator_CategoriesOnly"
+        "TestRunLuaFlashcartGenerator_FullCart"
+        "TestRunLuaFlashcartGenerator_MakeCart"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
   meta = {
     description = "CLI toolset for Arduboy";
     changelog = "https://github.com/randomouscrap98/ardugotools/releases/tag/v${version}";
