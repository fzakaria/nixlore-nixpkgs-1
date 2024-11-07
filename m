From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.orange3: use gitUpdater, remove with lib
Date: Thu, 07 Nov 2024 17:43:10 +0000
Message-ID: <354279.patch.3968b0b3d363@nixpkgs.nixlore.dev>
In-Reply-To: <354279@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279/commits/3968b0b3d36340cfa7696ff6341d244abe8d6a6b
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/orange3/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
index 146edc07bf06..89dfa82292b5 100644
--- a/pkgs/development/python-modules/orange3/default.nix
+++ b/pkgs/development/python-modules/orange3/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  gitUpdater,
   stdenv,
   baycomp,
   bottleneck,
@@ -17,7 +18,6 @@
   keyrings-alt,
   makeDesktopItem,
   matplotlib,
-  nix-update-script,
   numpy,
   oldest-supported-numpy,
   openpyxl,
@@ -165,7 +165,7 @@ let
     '';
 
     passthru = {
-      updateScript = nix-update-script { };
+      updateScript = gitUpdater { };
       tests.unittests = stdenv.mkDerivation {
         name = "${self.name}-tests";
         inherit (self) src;
@@ -211,12 +211,12 @@ let
       };
     };
 
-    meta = with lib; {
+    meta = {
       description = "Data mining and visualization toolbox for novice and expert alike";
       homepage = "https://orangedatamining.com/";
       changelog = "https://github.com/biolab/orange3/blob/${version}/CHANGELOG.md";
-      license = with licenses; [ gpl3Plus ];
-      maintainers = with maintainers; [ lucasew ];
+      license = [ lib.licenses.gpl3Plus ];
+      maintainers = [ lib.maintainers.lucasew ];
       mainProgram = "orange-canvas";
     };
   };
