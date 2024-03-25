From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] budgiePlugins.budgie-keyboard-autoswitch: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:16 +0000
Message-ID: <298832.patch.b41a4eee02d3@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/b41a4eee02d3713e5b270a03d92cf855b5d73221
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../desktops/budgie/plugins/budgie-extras/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 69f211b688ee..fe5cbf8a82bc 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -116,4 +116,15 @@ in
     isPython = true;
     meta.description = "Quick directory-browser applet";
   };
+
+  budgie-keyboard-autoswitch = mkBudgieExtrasPlugin {
+    pluginName = "keyboard-autoswitch";
+    moduleName = "budgie-keyboard-autoswitch";
+    isPython = true;
+    pythonPath = with python3Packages; [
+      psutil
+      dbus-python
+    ];
+    meta.description = "Set a different layout per application";
+  };
 }
