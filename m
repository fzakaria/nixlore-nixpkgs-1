From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] budgiePlugins.budgie-hotcorners: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:14 +0000
Message-ID: <298832.patch.3040d69129e5@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/3040d69129e53fa7b50c3c9cc365f0fa6f6a18bf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 557c36f3edac..71f705ec331c 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -7,6 +7,7 @@
 , json-glib
 , libgee
 , libhandy
+, libnotify
 , libpeas
 , pantheon
 , python3Packages
@@ -93,4 +94,19 @@ in
     ];
     meta.description = "Time of day in fuzzy way";
   };
+
+  budgie-hotcorners = mkBudgieExtrasPlugin {
+    pluginName = "hotcorners";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      json-glib
+      libnotify
+      libpeas
+    ];
+    postPatch = ''
+      patchShebangs budgie-hotcorners/applet/meson_post_install.py
+    '';
+    meta.description = "Set hotcorner actions";
+  };
 }
