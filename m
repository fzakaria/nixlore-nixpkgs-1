From: "Skythrew" <mael.guerin@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic: take NIXOS_OZONE_WL into account
Date: Tue, 15 Apr 2025 18:01:07 +0000
Message-ID: <398931.patch.669e46d96d67@nixpkgs.nixlore.dev>
In-Reply-To: <398931@nixpkgs.nixlore.dev>
References: <398931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398931/commits/669e46d96d679a3d254e69f12e166d560ea1e34a
X-GitHub-Login: Skythrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit changes the way the heroic executable is replaced in the desktop file.
Indeed, in the desktop file provided by Heroic, the argument "ozone-platform-hint=auto" is forced, making Heroic use Wayland by default.
This causes several bugs such as flickering due to Electron's bad compatibility with Wayland.
Thus, we remove this argument as it can be added thanks to the wrapper around the NIXOS_OZONE_WL environment variable.
---
 pkgs/games/heroic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
index 7f2ce5c9b8e4..d04a3418037f 100644
--- a/pkgs/games/heroic/default.nix
+++ b/pkgs/games/heroic/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -D "flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications/com.heroicgameslauncher.hgl.desktop"
     install -D "src/frontend/assets/heroic-icon.svg" "$out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg"
     substituteInPlace "$out/share/applications/com.heroicgameslauncher.hgl.desktop" \
-      --replace-fail "Exec=heroic-run" "Exec=heroic"
+      --replace-fail "Exec=heroic-run --ozone-platform-hint=auto" "Exec=heroic"
 
     runHook postInstall
   '';
