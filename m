From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] legcord: electron_32 -> electron_34
Date: Mon, 03 Mar 2025 09:18:27 +0000
Message-ID: <386652.patch.5dcce2aec9f5@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/5dcce2aec9f511f9aca8cd7ebdf6bf182ec8777e
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6596c4d521678b66b88e8f7f9320ce872e85f287)
---
 pkgs/by-name/le/legcord/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index b963e234b140..b0452d759f6a 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pnpm_9,
   nodejs,
-  electron_32,
+  electron_34,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
@@ -42,8 +42,8 @@ stdenv.mkDerivation rec {
 
     npm exec electron-builder -- \
       --dir \
-      -c.electronDist="${electron_32.dist}" \
-      -c.electronVersion="${electron_32.version}"
+      -c.electronDist="${electron_34.dist}" \
+      -c.electronVersion="${electron_34.version}"
 
     runHook postBuild
   '';
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
 
     install -Dm644 "build/icon.png" "$out/share/icons/hicolor/256x256/apps/legcord.png"
 
-    makeShellWrapper "${lib.getExe electron_32}" "$out/bin/legcord" \
+    makeShellWrapper "${lib.getExe electron_34}" "$out/bin/legcord" \
       --add-flags "$out/share/lib/legcord/resources/app.asar" \
       "''${gappsWrapperArgs[@]}" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
