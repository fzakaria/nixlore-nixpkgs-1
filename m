From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] castget: no with lib; in meta
Date: Wed, 12 Mar 2025 07:51:11 +0000
Message-ID: <389161.patch.4cccefb024e8@nixpkgs.nixlore.dev>
In-Reply-To: <389161@nixpkgs.nixlore.dev>
References: <389161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389161/commits/4cccefb024e8f4eaf264e970862a162dcd18a602
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castget/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/castget/package.nix b/pkgs/by-name/ca/castget/package.nix
index 3b73c5e47f38..2b0af67b6d2a 100644
--- a/pkgs/by-name/ca/castget/package.nix
+++ b/pkgs/by-name/ca/castget/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     ronn
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple, command-line based RSS enclosure downloader";
     mainProgram = "castget";
     longDescription = ''
@@ -53,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
       primarily intended for automatic, unattended downloading of podcasts.
     '';
     homepage = "https://castget.johndal.com/";
-    maintainers = with maintainers; [ doronbehar ];
-    license = licenses.gpl2;
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
   };
 })
