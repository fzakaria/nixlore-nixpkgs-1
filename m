From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] budgiePlugins.budgie-clockworks: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:10 +0000
Message-ID: <298832.patch.867a0987856c@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/867a0987856c219cdadd93eca52bec86d2dc3255
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 4dcc53075640..eb847f8ffa73 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -9,6 +9,7 @@
 , libhandy
 , libpeas
 , pantheon
+, python3Packages
 }:
 
 let
@@ -53,4 +54,15 @@ in
     ];
     meta.description = "Brightness controller for Budgie";
   };
+
+  budgie-clockworks = mkBudgieExtrasPlugin {
+    pluginName = "clockworks";
+    moduleName = "budgie_clockworks";
+    isPython = true;
+    pythonPath = with python3Packages; [
+      cairosvg
+      svgwrite
+    ];
+    meta.description = "Multi-clock applet to show the time across multiple timezones";
+  };
 }
