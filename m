From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lunatask: small improvements
Date: Tue, 05 Nov 2024 10:41:27 +0000
Message-ID: <353792.patch.674769e6790a@nixpkgs.nixlore.dev>
In-Reply-To: <353792@nixpkgs.nixlore.dev>
References: <353792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353792/commits/674769e6790a3a8234e13454896baea27a82695b
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunatask/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
index 75640de9452b..6955e3b33633 100644
--- a/pkgs/by-name/lu/lunatask/package.nix
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -10,27 +10,27 @@ let
 
   src = fetchurl {
     url = "https://lunatask.app/download/Lunatask-${version}.AppImage";
-    sha256 = "sha256-z1c3ACIRF8+iIy4ihEWqRDzalHyN5AvOdBxQG9sCXVs=";
+    hash = "sha256-z1c3ACIRF8+iIy4ihEWqRDzalHyN5AvOdBxQG9sCXVs=";
   };
 
-  appimageContents = appimageTools.extractType2 {
+  appimageContents = appimageTools.extract {
     inherit pname version src;
   };
 
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D -t $out/share/applications ${appimageContents}/lunatask.desktop
+    install -m 444 -D -t $out/share/icons/hicolor/512x512/apps ${appimageContents}/lunatask.png
+    substituteInPlace $out/share/applications/lunatask.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=lunatask'
   '';
 
   passthru.updateScript = ./update.py;
 
-  meta = with lib; {
+  meta = {
     description = "All-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app";
     longDescription = ''
       Lunatask is an all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app. It remembers stuff for you and keeps track of your mental health.
@@ -38,9 +38,9 @@ appimageTools.wrapType2 rec {
     homepage = "https://lunatask.app";
     downloadPage = "https://lunatask.app/download";
     changelog = "https://lunatask.app/releases/${version}";
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ henkery ];
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ henkery ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "lunatask";
   };
