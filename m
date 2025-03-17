From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] defold: remove unnecessary pre/postinstall hooks
Date: Mon, 17 Mar 2025 22:56:01 +0000
Message-ID: <390803.patch.beadfe3b0021@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/beadfe3b002174b242c5d5b47084c735d8e22f3b
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index 093008058d89..f4b0d57442fa 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -60,8 +60,6 @@ buildFHSEnv {
   ];
 
   extraInstallCommands = ''
-    runHook preInstall
-
     bsdtar -xf ${src}/packages/defold-*.jar --strip-components 2 icons/document.iconset
 
     install -Dm444 icon_16x16.png $out/share/icons/hicolor/16x16/apps/defold.png
@@ -71,8 +69,6 @@ buildFHSEnv {
     install -Dm444 icon_256x256.png $out/share/icons/hicolor/256x256/apps/defold.png
     install -Dm444 icon_256x256@2x.png $out/share/icons/hicolor/512x512/apps/defold.png
     install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/Defold.desktop
-
-    runHook postInstall
   '';
 
   executableName = "Defold";
