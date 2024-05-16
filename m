From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-symbols: unstable-2023-11-17 -> 4.0.0-unstable-2024-05-17
Date: Thu, 16 May 2024 20:34:22 +0000
Message-ID: <312296.patch.33589b279ef1@nixpkgs.nixlore.dev>
In-Reply-To: <312296@nixpkgs.nixlore.dev>
References: <312296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312296/commits/33589b279ef16c1e756017c681a210ab6e8d7a6f
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/material-symbols/default.nix | 28 ++++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/data/fonts/material-symbols/default.nix b/pkgs/data/fonts/material-symbols/default.nix
index b40f3c37cc61..8af5fa9d0d24 100644
--- a/pkgs/data/fonts/material-symbols/default.nix
+++ b/pkgs/data/fonts/material-symbols/default.nix
@@ -1,18 +1,19 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, rename
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  rename,
+  unstableGitUpdater,
 }:
-
 stdenvNoCC.mkDerivation {
   pname = "material-symbols";
-  version = "unstable-2023-11-17";
+  version = "4.0.0-unstable-2024-05-17";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "material-design-icons";
-    rev = "a90037f80d7db37279a7c1d863559e247ed81b05";
-    hash = "sha256-96nEvc9eBuAncPUun3JBeg+KW2GqT3mQNgdOCVdhEM0=";
+    rev = "ace1af08508a6562ef05055a606cf44ea583ce3b";
+    hash = "sha256-d5lojgYCXCcvcSfLWfcSKFsBGKB6Si/XreRqpkEKsa0=";
     sparseCheckout = [ "variablefont" ];
   };
 
@@ -28,12 +29,17 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
     description = "Material Symbols icons by Google";
     homepage = "https://fonts.google.com/icons";
     downloadPage = "https://github.com/google/material-design-icons";
     license = lib.licenses.asl20;
-    maintainers = with maintainers; [ fufexan ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [
+      fufexan
+      luftmensch-luftmensch
+    ];
+    platforms = lib.platforms.all;
   };
 }
