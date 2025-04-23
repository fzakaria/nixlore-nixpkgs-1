From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apksigner: refactor meta, add FliegendeWurst as maintainer
Date: Wed, 23 Apr 2025 14:59:51 +0000
Message-ID: <401142.patch.11d52165b4d4@nixpkgs.nixlore.dev>
In-Reply-To: <401142@nixpkgs.nixlore.dev>
References: <401142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401142/commits/11d52165b4d41cb5a0e13fe2b4eff746d2331aa4
X-GitHub-Login: FliegendeWurst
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
