From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] budgiePlugins.budgie-network-manager: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:17 +0000
Message-ID: <298832.patch.347a02767347@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/347a02767347ea3f06ef31799058831a74f86316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix      | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index fe5cbf8a82bc..2ef92038400c 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -7,8 +7,10 @@
 , json-glib
 , libgee
 , libhandy
+, libnma
 , libnotify
 , libpeas
+, networkmanager
 , pantheon
 , python3Packages
 }:
@@ -127,4 +129,17 @@ in
     ];
     meta.description = "Set a different layout per application";
   };
+
+  budgie-network-manager = mkBudgieExtrasPlugin {
+    pluginName = "network-manager";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      libgee
+      libnma
+      libpeas
+      networkmanager
+    ];
+    meta.description = "Network Applet for Budgie";
+  };
 }
