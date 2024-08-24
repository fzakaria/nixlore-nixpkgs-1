From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veilid: add updateScript
Date: Sat, 24 Aug 2024 06:14:00 +0000
Message-ID: <336958.patch.2e73274b6053@nixpkgs.nixlore.dev>
In-Reply-To: <336958@nixpkgs.nixlore.dev>
References: <336958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336958/commits/2e73274b605341828eb1aae87087c694eb29ad18
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/veilid/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
index ad78af648d21..c41f4b414af0 100644
--- a/pkgs/tools/networking/veilid/default.nix
+++ b/pkgs/tools/networking/veilid/default.nix
@@ -9,6 +9,7 @@
 , cmake
 , testers
 , veilid
+, gitUpdater
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -54,9 +55,12 @@ rustPlatform.buildRustPackage rec {
     moveToOutput "lib" "$lib"
   '';
 
-  passthru.tests = {
-    veilid-version = testers.testVersion {
-      package = veilid;
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      veilid-version = testers.testVersion {
+        package = veilid;
+      };
     };
   };
 
