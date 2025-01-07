From: "lain ping tool" <35755164+l1npengtul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] add with lib.licenses
Date: Tue, 07 Jan 2025 11:34:33 +0000
Message-ID: <371759.patch.d4be382a71e9@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/d4be382a71e93d9e9df0c0e584ef74f3e8112509
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/by-name/ai/airwin2rack/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 2b8579b933f8..461496dcf818 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -214,12 +214,11 @@ stdenv.mkDerivation {
     description = "JUCE Plugin Version of Airwindows Consolidated";
     homepage = "https://airwindows.com/";
     platforms = [ "x86_64-linux" ];
-    license =
-      [ lib.licenses.mit ]
-      ++ lib.optional enableVCVRack [
-        lib.licenses.gpl3Plus
-        lib.licenses.cc-by-nc-40
-        lib.licenses.unfreeRedistributable
+    license = with lib.licenses
+      [ mit ] ++ lib.optional enableVCVRack [
+        gpl3Plus
+        cc-by-nc-40
+        unfreeRedistributable
       ];
     mainProgram = "Airwindows Consolidated";
     maintainers = [ lib.maintainers.l1npengtul ];
