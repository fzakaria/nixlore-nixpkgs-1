From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] catppuccin-fcitx5: add rounded corners support
Date: Sun, 18 May 2025 00:06:56 +0000
Message-ID: <408205.patch.b485c52e8f98@nixpkgs.nixlore.dev>
In-Reply-To: <408205@nixpkgs.nixlore.dev>
References: <408205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408205/commits/b485c52e8f98cc87afdcad84e1c1b89a0f4b7182
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure if this is the *best* way to do this per se, but it
works for now
---
 pkgs/by-name/ca/catppuccin-fcitx5/package.nix | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
index 07af8309f261..ef769a011d05 100644
--- a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
+++ b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
@@ -3,6 +3,8 @@
   stdenvNoCC,
   fetchFromGitHub,
   unstableGitUpdater,
+
+  withRoundedCorners ? false,
 }:
 stdenvNoCC.mkDerivation {
   pname = "catppuccin-fcitx5";
@@ -18,12 +20,19 @@ stdenvNoCC.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/fcitx5
-    cp -r src $out/share/fcitx5/themes
-    runHook postInstall
-  '';
+  installPhase =
+    ''
+      runHook preInstall
+    ''
+    + lib.optionalString withRoundedCorners ''
+      find src -name theme.conf -exec sed -iE 's/^# (Image=(panel|highlight).svg)/\1/' {} +
+    ''
+    + ''
+      mkdir -p $out/share/fcitx5
+      cp -r src $out/share/fcitx5/themes
+
+      runHook postInstall
+    '';
 
   passthru.updateScript = unstableGitUpdater { };
 
