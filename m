From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] budgiePlugins.budgie-showtime: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:21 +0000
Message-ID: <298832.patch.dabb71218a09@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/dabb71218a099dad8af4618f2447be4ae236acc3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 1569cde0854a..79b91a85cd4f 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -10,6 +10,7 @@
 , libnma
 , libnotify
 , libpeas
+, libwnck
 , networkmanager
 , pantheon
 , python3Packages
@@ -170,4 +171,15 @@ in
     isPython = true;
     meta.description = "Lock or unlock the screen for rotation";
   };
+
+  budgie-showtime = mkBudgieExtrasPlugin {
+    pluginName = "showtime";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      libpeas
+      libwnck
+    ];
+    meta.description = "Desktop time & date";
+  };
 }
