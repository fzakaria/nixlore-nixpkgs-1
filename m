From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] defold: remove unnecessary copying
Date: Mon, 17 Mar 2025 22:55:58 +0000
Message-ID: <390803.patch.479fd9dd4f29@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/479fd9dd4f298a0b1471bda8ad788edf053d70b1
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index 8fcfffadc4c6..2f5d8b6759ea 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -63,9 +63,6 @@ buildFHSEnv {
   extraInstallCommands = ''
     runHook preInstall
 
-    mkdir -p $out/opt
-    cp -r ${defold} $out/opt/Defold
-
     bsdtar -xf ${defold}/packages/defold-*.jar --strip-components 2 icons/document.iconset
 
     install -Dm444 icon_16x16.png $out/share/icons/hicolor/16x16/apps/defold.png
@@ -80,7 +77,7 @@ buildFHSEnv {
   '';
 
   executableName = "Defold";
-  runScript = "Defold";
+  runScript = "${defold}/Defold";
 
   meta = {
     description = "Game engine for development of desktop, mobile and web games";
