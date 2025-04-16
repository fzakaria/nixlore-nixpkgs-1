From: "Skythrew" <mael.guerin@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic: take NIXOS_OZONE_WL into account
Date: Wed, 16 Apr 2025 08:54:48 +0000
Message-ID: <399138.patch.eee86cc546f9@nixpkgs.nixlore.dev>
In-Reply-To: <399138@nixpkgs.nixlore.dev>
References: <399138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399138/commits/eee86cc546f9f833919ae7a6e70fa15655b0a067
X-GitHub-Login: Skythrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit changes the way the heroic executable is replaced in the desktop file.
Indeed, in the desktop file provided by Heroic, the argument "ozone-platform-hint=auto" is forced, making Heroic use Wayland by default.
This causes several bugs such as flickering due to Electron's bad compatibility with Wayland.
Thus, we remove this argument as it can be added thanks to the wrapper around the NIXOS_OZONE_WL environment variable.

(cherry picked from commit 62b317109d94f6b318cb498d432c5b7dd68b75c6)
---
 pkgs/games/heroic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
index 437120f3977f..a97118d0156b 100644
--- a/pkgs/games/heroic/default.nix
+++ b/pkgs/games/heroic/default.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime}}"
 
     substituteInPlace "$out/share/heroic/flatpak/com.heroicgameslauncher.hgl.desktop" \
-      --replace-fail "Exec=heroic-run" "Exec=heroic"
+      --replace-fail "Exec=heroic-run --ozone-platform-hint=auto" "Exec=heroic"
     mkdir -p "$out/share/applications" "$out/share/icons/hicolor/scalable/apps"
     ln -s "$out/share/heroic/flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications"
     ln -s "$out/share/heroic/src/frontend/assets/heroic-icon.svg" "$out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg"
