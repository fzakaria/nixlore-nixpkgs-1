From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atlauncher: make desktop item attrs static
Date: Tue, 23 Jan 2024 14:12:52 +0000
Message-ID: <283227.patch.6b3ba452ed04@nixpkgs.nixlore.dev>
In-Reply-To: <283227@nixpkgs.nixlore.dev>
References: <283227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283227/commits/6b3ba452ed04e8723bd0ba1dd617cdd13b43da84
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding pname would change the desktop item attributes which is a regression
---
 pkgs/by-name/at/atlauncher/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index c9c4308f4f8e..81d0fdedc14e 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -32,16 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "--no-launcher-update"
 
     mkdir -p $out/share/icons/hicolor/scalable/apps
-    cp $ICON $out/share/icons/hicolor/scalable/apps/${finalAttrs.pname}.svg
+    cp $ICON $out/share/icons/hicolor/scalable/apps/atlauncher.svg
 
     runHook postInstall
   '';
 
   desktopItems = [
     (makeDesktopItem {
-      name = finalAttrs.pname;
-      exec = finalAttrs.pname;
-      icon = finalAttrs.pname;
+      name = "atlauncher";
+      exec = "atlauncher";
+      icon = "atlauncher";
       desktopName = "ATLauncher";
       categories = [ "Game" ];
     })
