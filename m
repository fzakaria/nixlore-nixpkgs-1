From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] deepin.dde-shell: 1.0.2 -> 1.0.9
Date: Mon, 06 Jan 2025 09:17:07 +0000
Message-ID: <371369.patch.0166e10881f9@nixpkgs.nixlore.dev>
In-Reply-To: <371369@nixpkgs.nixlore.dev>
References: <371369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371369/commits/0166e10881f9ed6d6d5a496ef471f4d0ff843448
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16db3c0ba53523b8bcfbde17ba3908b6d6356d29)
---
 .../deepin/core/dde-shell/default.nix         |  9 ++++++---
 .../fix-dock-can-not-show-with-qt6_8.diff     | 20 -------------------
 2 files changed, 6 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/core/dde-shell/fix-dock-can-not-show-with-qt6_8.diff

diff --git a/pkgs/desktops/deepin/core/dde-shell/default.nix b/pkgs/desktops/deepin/core/dde-shell/default.nix
index ee1558ef6145..62663f6756e9 100644
--- a/pkgs/desktops/deepin/core/dde-shell/default.nix
+++ b/pkgs/desktops/deepin/core/dde-shell/default.nix
@@ -13,26 +13,27 @@
   qt6integration,
   qt6platform-plugins,
   dde-tray-loader,
+  dde-application-manager,
   wayland,
   wayland-protocols,
+  treeland-protocols,
   yaml-cpp,
   xorg,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dde-shell";
-  version = "1.0.2";
+  version = "1.0.9";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = "dde-shell";
     rev = finalAttrs.version;
-    hash = "sha256-I3z6HL1h3qmLfOrwhyLhtSz3og4kHcAdlHJx4+SgPRo=";
+    hash = "sha256-Gko1fFut5zWH/L6X5hEe5OZBjRIbKWIrrjjhh2wrsCg=";
   };
 
   patches = [
     ./fix-path-for-nixos.diff
-    ./fix-dock-can-not-show-with-qt6_8.diff
   ];
 
   postPatch = ''
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dde-tray-loader
+    dde-application-manager
     dtk6declarative
     dtk6widget
     dde-qt-dbus-factory
@@ -66,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6integration
     wayland
     wayland-protocols
+    treeland-protocols
     yaml-cpp
     xorg.libXcursor
     xorg.libXres
diff --git a/pkgs/desktops/deepin/core/dde-shell/fix-dock-can-not-show-with-qt6_8.diff b/pkgs/desktops/deepin/core/dde-shell/fix-dock-can-not-show-with-qt6_8.diff
deleted file mode 100644
index c372dc1e5cf2..000000000000
--- a/pkgs/desktops/deepin/core/dde-shell/fix-dock-can-not-show-with-qt6_8.diff
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/panels/dock/OverflowContainer.qml b/panels/dock/OverflowContainer.qml
-index 74ca966..312f2a0 100644
---- a/panels/dock/OverflowContainer.qml
-+++ b/panels/dock/OverflowContainer.qml
-@@ -52,13 +52,13 @@ Item {
-         for (let child of listView.contentItem.visibleChildren) {
-             width = calculateImplicitWidth(width, child.implicitWidth)
-         }
--        return width
-+        return Math.max(width, 1)
-     }
-     implicitHeight: {
-         let height = 0
-         for (let child of listView.contentItem.visibleChildren) {
-             height = calculateImplicitHeight(height, child.implicitHeight)
-         }
--        return height
-+        return Math.max(height, 1)
-     }
- }
