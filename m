From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nuclear; nixfmt; modernize derivation
Date: Sun, 28 Jul 2024 13:18:53 +0000
Message-ID: <330646.patch.31ab3c256482@nixpkgs.nixlore.dev>
In-Reply-To: <330646@nixpkgs.nixlore.dev>
References: <330646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330646/commits/31ab3c256482bf26015bdb7755a109b8a513d069
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuclear/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 787904e3d338..de4c46624221 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -1,6 +1,7 @@
-{ appimageTools
-, lib
-, fetchurl
+{
+  appimageTools,
+  lib,
+  fetchurl,
 }:
 let
   pname = "nuclear";
@@ -19,17 +20,16 @@ appimageTools.wrapType2 {
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Streaming music player that finds free music for you";
     homepage = "https://nuclear.js.org/";
-    license = licenses.agpl3Plus;
-    maintainers = [ maintainers.NotAShelf ];
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.NotAShelf ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "nuclear";
   };
 }
-
