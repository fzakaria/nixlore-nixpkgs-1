From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] segger-jlink: remove 'with lib;' antipattern from meta
Date: Tue, 08 Apr 2025 20:42:27 +0000
Message-ID: <397211.patch.b27f4ff50d50@nixpkgs.nixlore.dev>
In-Reply-To: <397211@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211/commits/b27f4ff50d50feb4e50c325cec093c9054e95c31
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/by-name/se/segger-jlink/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
index c0a4ee43bbeb..11f0aa1ebda9 100644
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ b/pkgs/by-name/se/segger-jlink/package.nix
@@ -219,13 +219,13 @@ stdenv.mkDerivation (
 
     passthru.updateScript = ./update.py;
 
-    meta = with lib; {
+    meta = {
       description = "J-Link Software and Documentation pack";
       homepage = "https://www.segger.com/downloads/jlink/#J-LinkSoftwareAndDocumentationPack";
       changelog = "https://www.segger.com/downloads/jlink/ReleaseNotes_JLink.html";
-      license = licenses.unfree;
-      platforms = attrNames supported;
-      maintainers = with maintainers; [
+      license = lib.licenses.unfree;
+      platforms = lib.attrNames supported;
+      maintainers = with lib.maintainers; [
         FlorianFranzen
         h7x4
         stargate01
