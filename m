From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xfce.xfce4-datetime-plugin: Remove
Date: Tue, 20 May 2025 13:40:40 +0000
Message-ID: <409074.patch.d928858be80a@nixpkgs.nixlore.dev>
In-Reply-To: <409074@nixpkgs.nixlore.dev>
References: <409074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409074/commits/d928858be80a8a7a68cdf25192d7c6f47d1bc080
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained.
---
 pkgs/desktops/xfce/default.nix                |  7 ++--
 .../xfce4-datetime-plugin/default.nix         | 32 -------------------
 2 files changed, 5 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-datetime-plugin/default.nix

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index bfff7d4b9387..2a907a4ba39c 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -119,8 +119,6 @@ makeScopeWithSplicing' {
 
       xfce4-cpugraph-plugin = callPackage ./panel-plugins/xfce4-cpugraph-plugin { };
 
-      xfce4-datetime-plugin = callPackage ./panel-plugins/xfce4-datetime-plugin { };
-
       xfce4-dockbarx-plugin = callPackage ./panel-plugins/xfce4-dockbarx-plugin { };
 
       xfce4-docklike-plugin = callPackage ./panel-plugins/xfce4-docklike-plugin { };
@@ -173,6 +171,11 @@ makeScopeWithSplicing' {
 
       thunar-bare = self.thunar.override { thunarPlugins = [ ]; }; # added 2019-11-04
 
+      xfce4-datetime-plugin = throw ''
+        xfce4-datetime-plugin has been removed: this plugin has been merged into the xfce4-panel's built-in clock
+        plugin and thus no longer maintained upstream, see https://gitlab.xfce.org/xfce/xfce4-panel/-/issues/563.
+      ''; # Added 2025-05-20
+
       xfce4-embed-plugin = throw "xfce4-embed-plugin has been removed, as it was broken"; # Added 2024-07-15
 
       xfce4-hardware-monitor-plugin = throw "xfce.xfce4-hardware-monitor-plugin has been removed: abandoned by upstream and does not build"; # added 2023-01-15
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-datetime-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-datetime-plugin/default.nix
deleted file mode 100644
index 387f800f9832..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-datetime-plugin/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  mkXfceDerivation,
-  lib,
-  intltool,
-  libxfce4ui,
-  xfce4-panel,
-  gettext,
-}:
-
-mkXfceDerivation {
-  category = "panel-plugins";
-  pname = "xfce4-datetime-plugin";
-  version = "0.8.3";
-
-  rev-prefix = "xfce4-datetime-plugin-";
-  sha256 = "sha256-dpN5ZN7VjgO1GQ6v8NXuBKACyIwIosaiVGtmLEb6auI=";
-
-  nativeBuildInputs = [
-    gettext
-    intltool
-  ];
-
-  buildInputs = [
-    libxfce4ui
-    xfce4-panel
-  ];
-
-  meta = with lib; {
-    description = "Shows the date and time in the panel, and a calendar appears when you left-click on it";
-    teams = [ teams.xfce ];
-  };
-}
