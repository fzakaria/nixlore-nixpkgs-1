From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gui-for-singbox: 1.9.0 -> 1.9.1
Date: Wed, 15 Jan 2025 11:08:08 +0000
Message-ID: <374018.patch.501bd0cd3a4d@nixpkgs.nixlore.dev>
In-Reply-To: <374018@nixpkgs.nixlore.dev>
References: <374018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374018/commits/501bd0cd3a4d46feb739d6802c3b854c75ddc555
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gui-for-singbox/package.nix | 54 ++++++++++-----------
 1 file changed, 26 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
index 67b4d71e4388..733048ea5e48 100644
--- a/pkgs/by-name/gu/gui-for-singbox/package.nix
+++ b/pkgs/by-name/gu/gui-for-singbox/package.nix
@@ -18,13 +18,21 @@
 
 let
   pname = "gui-for-singbox";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "GUI-for-Cores";
     repo = "GUI.for.SingBox";
     tag = "v${version}";
-    hash = "sha256-5zd4CVWVR+E3E097Xjd/V6QFRV9Ye2UQvBalAQ9zqXc=";
+    hash = "sha256-IDatiEEhZDK6WSvEGx1w+Kso4d3nRvERhnfFn/RIA2A=";
+  };
+
+  metaCommon = {
+    description = "SingBox GUI program developed by vue3 + wails";
+    homepage = "https://github.com/GUI-for-Cores/GUI.for.SingBox";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ aucub ];
+    platforms = lib.platforms.linux;
   };
 
   frontend = stdenv.mkDerivation (finalAttrs: {
@@ -54,17 +62,12 @@ let
     installPhase = ''
       runHook preInstall
 
-      cp -r ./dist $out
+      cp -r dist $out
 
       runHook postInstall
     '';
 
-    meta = {
-      description = "GUI program developed by vue3";
-      license = with lib.licenses; [ gpl3Plus ];
-      maintainers = with lib.maintainers; [ aucub ];
-      platforms = lib.platforms.linux;
-    };
+    meta = metaCommon;
   });
 in
 
@@ -98,6 +101,18 @@ buildGoModule {
     libsoup_3
   ];
 
+  preBuild = ''
+    cp -r ${frontend} frontend/dist
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    wails build -m -s -trimpath -skipbindings -devtools -tags webkit2_40 -o GUI.for.SingBox
+
+    runHook postBuild
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "gui-for-singbox";
@@ -114,22 +129,10 @@ buildGoModule {
     })
   ];
 
-  preBuild = ''
-    cp -r ${frontend} ./frontend/dist
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    wails build -m -s -trimpath -skipbindings -devtools -tags webkit2_40 -o GUI.for.SingBox
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
-    install -Dm 0755 ./build/bin/GUI.for.SingBox $out/bin/GUI.for.SingBox
+    install -Dm 0755 build/bin/GUI.for.SingBox $out/bin/GUI.for.SingBox
     install -Dm 0644 build/appicon.png $out/share/pixmaps/gui-for-singbox.png
 
     runHook postInstall
@@ -143,12 +146,7 @@ buildGoModule {
     })
   ];
 
-  meta = {
-    description = "SingBox GUI program developed by vue3 + wails";
-    homepage = "https://github.com/GUI-for-Cores/GUI.for.SingBox";
+  meta = metaCommon // {
     mainProgram = "GUI.for.SingBox";
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ aucub ];
-    platforms = lib.platforms.linux;
   };
 }
