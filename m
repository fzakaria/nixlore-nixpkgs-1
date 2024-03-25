From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] budgiePlugins.budgie-brightness-controller: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:09 +0000
Message-ID: <298832.patch.9c2cf225c264@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/9c2cf225c26438af9cdffcd04e77c64549265f4f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index e17a3e40c5e7..4dcc53075640 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -1,6 +1,7 @@
 { callPackage
 , appstream
 , budgie
+, gnome
 , gnome-menus
 , gtk3
 , json-glib
@@ -41,4 +42,15 @@ in
     ];
     meta.description = "Application launcher for Budgie";
   };
+
+  budgie-brightness-controller = mkBudgieExtrasPlugin {
+    pluginName = "brightness-controller";
+    buildInputs = [
+      budgie.budgie-desktop
+      gnome.gnome-settings-daemon
+      gtk3
+      libpeas
+    ];
+    meta.description = "Brightness controller for Budgie";
+  };
 }
