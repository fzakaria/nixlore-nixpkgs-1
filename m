From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpscorrelate: 2.2 -> 2.3
Date: Fri, 14 Feb 2025 13:05:07 +0000
Message-ID: <382038.patch.cee1dfaec651@nixpkgs.nixlore.dev>
In-Reply-To: <382038@nixpkgs.nixlore.dev>
References: <382038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382038/commits/cee1dfaec651086b5a2ac4bb35922afee62f8a2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpscorrelate/package.nix | 27 ++++++++++++------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gp/gpscorrelate/package.nix b/pkgs/by-name/gp/gpscorrelate/package.nix
index c03d9204a765..5d9107343c26 100644
--- a/pkgs/by-name/gp/gpscorrelate/package.nix
+++ b/pkgs/by-name/gp/gpscorrelate/package.nix
@@ -14,15 +14,15 @@
   desktopToDarwinBundle,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gpscorrelate";
-  version = "2.2";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "dfandrich";
     repo = "gpscorrelate";
-    rev = version;
-    hash = "sha256-H1kqOzL79/Y1kHVEQ5y9JRWTDCBMbtEPo75drm8+7Qo=";
+    tag = finalAttrs.version;
+    hash = "sha256-7uNYwnMkW9jlt3kBrNqkhJsDoVkUFbCmqt0lQv8bRE0=";
   };
 
   nativeBuildInputs = [
@@ -55,14 +55,14 @@ stdenv.mkDerivation rec {
     "install-desktop-file"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "GPS photo correlation tool, to add EXIF geotags";
 
     longDescription = ''
-      Digital cameras are cool.  So is GPS.  And, EXIF tags are really
+      Digital cameras are cool. So is GPS. And, EXIF tags are really
       cool too.
 
-      What happens when you merge the three?  You end up with a set of
+      What happens when you merge the three? You end up with a set of
       photos taken with a digital camera that are "stamped" with the
       location at which they were taken.
 
@@ -70,14 +70,15 @@ stdenv.mkDerivation rec {
 
       A variety of programs exist around the place to match GPS data
       with digital camera photos, but most of them are Windows or
-      MacOS only.  Which doesn't really suit me that much. Also, each
+      MacOS only. Which doesn't really suit me that much. Also, each
       one takes the GPS data in a different format.
     '';
 
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     homepage = "https://dfandrich.github.io/gpscorrelate/";
-    changelog = "https://github.com/dfandrich/gpscorrelate/releases/tag/${src.rev}";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ sikmir ];
+    changelog = "https://github.com/dfandrich/gpscorrelate/releases/tag/${finalAttrs.version}";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sikmir ];
+    mainProgram = "gpscorrelate";
   };
-}
+})
