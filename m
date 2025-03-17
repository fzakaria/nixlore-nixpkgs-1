From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] defold: fix name overlap with license
Date: Mon, 17 Mar 2025 22:55:59 +0000
Message-ID: <390803.patch.8301b6d2710c@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/8301b6d2710cbb04664418bc8fe043f55c1c3673
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index 2f5d8b6759ea..c20362eed776 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -8,7 +8,7 @@
 let
   version = "1.9.8";
 
-  defold = fetchzip {
+  src = fetchzip {
     url = "https://github.com/defold/defold/releases/download/${version}/Defold-x86_64-linux.zip";
     hash = "sha256-Pn7jNw8oFZfgn5vHuJ3H9n+6YQ9cTev9ntDFrCiJI9s=";
   };
@@ -63,7 +63,7 @@ buildFHSEnv {
   extraInstallCommands = ''
     runHook preInstall
 
-    bsdtar -xf ${defold}/packages/defold-*.jar --strip-components 2 icons/document.iconset
+    bsdtar -xf ${src}/packages/defold-*.jar --strip-components 2 icons/document.iconset
 
     install -Dm444 icon_16x16.png $out/share/icons/hicolor/16x16/apps/defold.png
     install -Dm444 icon_16x16@2x.png $out/share/icons/hicolor/32x32/apps/defold.png
@@ -77,7 +77,7 @@ buildFHSEnv {
   '';
 
   executableName = "Defold";
-  runScript = "${defold}/Defold";
+  runScript = "${src}/Defold";
 
   meta = {
     description = "Game engine for development of desktop, mobile and web games";
