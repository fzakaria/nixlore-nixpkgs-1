From: "Kane York" <kanepyork@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: fix factorio#113202
Date: Tue, 21 Jan 2025 00:48:22 +0000
Message-ID: <375414.patch.494724bc80c8@nixpkgs.nixlore.dev>
In-Reply-To: <375414@nixpkgs.nixlore.dev>
References: <375414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375414/commits/494724bc80c8af04862aca9691e86dce9be35ec7
X-GitHub-Login: riking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2 games don't have the cursor-shape-v1 protocol backported to stable, so they need a little extra help to find the cursors under Wayland.

Note that the game developers applied a fix for Gnome Wayland, but Plasma still needs this environment variable.

Link: https://forums.factorio.com/113202
---
 pkgs/by-name/st/steam/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 6dbea9b09bcf..b1a68bac7a13 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -89,6 +89,10 @@ let
       export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
       export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
 
+      # This is needed on KDE Plasma + Wayland + SDL 2 Stable to find the cursors properly. Already fixed in SDL3 (cursor-shape-v1) and in Gnome.
+      # https://forums.factorio.com/113202
+      export XCURSOR_PATH=$(readlink -f /run/current-system/sw)/share/icons
+
       set -a
       ${lib.toShellVars extraEnv}
       set +a
