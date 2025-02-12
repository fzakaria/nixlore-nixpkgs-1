From: "ymstnt" <21342713+ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.9.9.16 -> 0.9.9.18
Date: Wed, 12 Feb 2025 18:15:59 +0000
Message-ID: <381513.patch.1e77a2a2e89b@nixpkgs.nixlore.dev>
In-Reply-To: <381513@nixpkgs.nixlore.dev>
References: <381513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381513/commits/1e77a2a2e89b1b7fa1fb9e31e1400b7f3b63a336
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 9b4a6e10e2ff..75e4f7dfad3f 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "0.9.9.16";
+  version = "0.9.9.18";
   pname = "hifile";
 
   src = fetchurl {
     url = "https://www.hifile.app/files/HiFile-${version}.AppImage";
-    hash = "sha256-/5ZAAq6yQQZ8NxlCeXp1jJ+fqewIGuBGD+KpjirfCjU=";
+    hash = "sha256-N/q7uIXcl1Gl4iBiFr46XK6cVc1mbiQc0qov9GvpjDw=";
   };
 
   appimageContents = appimageTools.extractType2 {
@@ -18,28 +18,29 @@ let
   };
 
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/HiFile.desktop $out/share/applications/HiFile.desktop
     install -m 444 -D ${appimageContents}/HiFile.png $out/share/icons/hicolor/512x512/apps/HiFile.png
     substituteInPlace $out/share/applications/HiFile.desktop \
-      --replace-fail 'Exec=HiFile' 'Exec=${pname}'
+      --replace-fail 'Exec=HiFile' 'Exec=hifile'
   '';
 
   passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
+  meta = {
     description = "Dual-pane graphical file manager for Windows, macOS and Linux";
     longDescription = ''
       HiFile is the next evolution of file managers. Its mission is to increase your productivity whenever you work with files or folders. It aims to be better in every way - more convenient, more versatile, more efficient, more elegant, more customizable, and more fun.
     '';
     homepage = "https://www.hifile.app/";
     downloadPage = "https://www.hifile.app/download";
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ ymstnt ];
+    changelog = "https://www.hifile.app/changelog";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ ymstnt ];
     mainProgram = "hifile";
     platforms = [ "x86_64-linux" ];
   };
