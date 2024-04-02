From: "Florentin Labelle" <101594032+florentinl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: fix screen sharing on wayland
Date: Tue, 02 Apr 2024 02:54:11 +0000
Message-ID: <300849.patch.1e8cff1defb2@nixpkgs.nixlore.dev>
In-Reply-To: <300849@nixpkgs.nixlore.dev>
References: <300849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300849/commits/1e8cff1defb287b032ddae07a9627a39df0c9231
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29fbffb84d135d30dbfd2caad70634eb58e5fbb6)
---
 .../networking/browsers/microsoft-edge/browser.nix             | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
index 9d3da97fff8c..c0868faa5c2c 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
@@ -22,6 +22,7 @@
 , expat
 , libdrm
 , libxkbcommon
+, pipewire
 , gtk3
 , pango
 , cairo
@@ -81,7 +82,7 @@ stdenv.mkDerivation rec {
         xorg.libxcb cups.lib dbus.lib expat libdrm
         xorg.libXcomposite xorg.libXdamage xorg.libXext
         xorg.libXfixes xorg.libXrandr libxkbcommon
-        gtk3 pango cairo gdk-pixbuf mesa
+        pipewire gtk3 pango cairo gdk-pixbuf mesa
         alsa-lib at-spi2-core xorg.libxshmfence systemd wayland
       ];
       naclHelper = lib.makeLibraryPath [
