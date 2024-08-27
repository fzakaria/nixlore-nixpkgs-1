From: "Vincent Ambo" <mail@tazj.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] eaglemode: add missing htmldoc runtime dependency
Date: Tue, 27 Aug 2024 13:41:21 +0000
Message-ID: <337714.patch.9b14dedf4700@nixpkgs.nixlore.dev>
In-Reply-To: <337714@nixpkgs.nixlore.dev>
References: <337714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337714/commits/9b14dedf47007489a19fb6f9e76134b5b6b4e162
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/eaglemode/default.nix | 27 ++++++++++++--------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/eaglemode/default.nix b/pkgs/applications/misc/eaglemode/default.nix
index aa2b7fc8c47d..c081cac6e4db 100644
--- a/pkgs/applications/misc/eaglemode/default.nix
+++ b/pkgs/applications/misc/eaglemode/default.nix
@@ -79,16 +79,23 @@ stdenv.mkDerivation rec {
     "info"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    perl make.pl install dir=$out
-    wrapProgram $out/bin/eaglemode --set EM_DIR "$out" --prefix LD_LIBRARY_PATH : "$out/lib" --prefix PATH : "${ghostscript}/bin"
-    for i in 32 48 96; do
-      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
-      ln -s $out/res/icons/${pname}$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/${pname}.png
-    done
-    runHook postInstall
-  '';
+  installPhase =
+    let
+      runtimeDeps = lib.makeBinPath [
+        ghostscript # renders the manual
+        htmldoc # renders HTML files in file browser
+      ];
+    in
+    ''
+      runHook preInstall
+      perl make.pl install dir=$out
+      wrapProgram $out/bin/eaglemode --set EM_DIR "$out" --prefix LD_LIBRARY_PATH : "$out/lib" --prefix PATH : "${runtimeDeps}"
+      for i in 32 48 96; do
+        mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
+        ln -s $out/res/icons/${pname}$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/${pname}.png
+      done
+      runHook postInstall
+    '';
 
   desktopItems = [
     (makeDesktopItem {
