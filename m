From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] budgiePlugins.budgie-applications-menu: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:08 +0000
Message-ID: <298832.patch.e0728fe848af@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/e0728fe848af25ba798caf08e0259288ac212145
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 3f37d43a1999..e17a3e40c5e7 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -1,5 +1,13 @@
 { callPackage
+, appstream
+, budgie
 , gnome-menus
+, gtk3
+, json-glib
+, libgee
+, libhandy
+, libpeas
+, pantheon
 }:
 
 let
@@ -18,4 +26,19 @@ in
     ];
     meta.description = "This applet lists your favourite apps";
   };
+
+  budgie-applications-menu = mkBudgieExtrasPlugin {
+    pluginName = "applications-menu";
+    buildInputs = [
+      appstream
+      budgie.budgie-desktop
+      gtk3
+      json-glib
+      libgee
+      libhandy
+      libpeas
+      pantheon.granite
+    ];
+    meta.description = "Application launcher for Budgie";
+  };
 }
