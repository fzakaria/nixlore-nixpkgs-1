From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yuview: 2.13 -> 2.14
Date: Thu, 05 Jun 2025 01:57:02 +0000
Message-ID: <414111.patch.eacd2bfd357a@nixpkgs.nixlore.dev>
In-Reply-To: <414111@nixpkgs.nixlore.dev>
References: <414111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414111/commits/eacd2bfd357aedb84a7ba91bc6b44856674e3651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/IENT/YUView/compare/v2.13...v2.14
---
 pkgs/applications/video/yuview/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/yuview/default.nix b/pkgs/applications/video/yuview/default.nix
index 3a15d32c4205..1148dfa252d4 100644
--- a/pkgs/applications/video/yuview/default.nix
+++ b/pkgs/applications/video/yuview/default.nix
@@ -6,15 +6,15 @@
   wrapQtAppsHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "yuview";
-  version = "2.13";
+  version = "2.14";
 
   src = fetchFromGitHub {
     owner = "IENT";
     repo = "YUView";
-    rev = "v.${version}";
-    sha256 = "sha256-2mNIuyY/ni+zkUc8V/iXUEa7JeBJyOnNod7friMYAm8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YuKPRYBr1CKrwickk1T89ZCYFt99jP86tdanp+JZMO4=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/IENT/YUView/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://ient.github.io/YUView";
     description = "YUV Viewer and Analysis Tool";
     longDescription = ''
@@ -42,9 +43,9 @@ stdenv.mkDerivation rec {
       sequences, and many more. Further information can be found in the YUV help
       in the application itself or in our wiki.
     '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ leixb ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ leixb ];
+    platforms = lib.platforms.unix;
     mainProgram = "YUView";
   };
-}
+})
