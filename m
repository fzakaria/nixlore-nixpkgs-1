From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/73] apksigner: refactor meta, add FliegendeWurst as maintainer
Date: Fri, 25 Apr 2025 18:56:02 +0000
Message-ID: <401842.patch.776edac76e25@nixpkgs.nixlore.dev>
In-Reply-To: <401842@nixpkgs.nixlore.dev>
References: <401842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401842/commits/776edac76e253d3bc5a94edc4129a132d97f10d7
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous homepage redirects to new value.
---
 pkgs/by-name/ap/apksigner/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/apksigner/package.nix b/pkgs/by-name/ap/apksigner/package.nix
index 84391b020bdc..ce6f1ffa1faf 100644
--- a/pkgs/by-name/ap/apksigner/package.nix
+++ b/pkgs/by-name/ap/apksigner/package.nix
@@ -62,12 +62,17 @@ stdenv.mkDerivation rec {
       --add-flags "-jar $out/lib/apksigner.jar"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Command line tool to sign and verify Android APKs";
     mainProgram = "apksigner";
-    homepage = "https://developer.android.com/studio/command-line/apksigner";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ linsui ] ++ lib.teams.android.members;
-    platforms = platforms.unix;
+    homepage = "https://developer.android.com/tools/apksigner";
+    downloadPage = "https://android.googlesource.com/platform/tools/apksig/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      linsui
+      fliegendewurst
+    ];
+    teams = [ lib.teams.android ];
+    platforms = lib.platforms.unix;
   };
 }
