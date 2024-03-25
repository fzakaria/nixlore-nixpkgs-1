From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] budgiePlugins.budgie-dropby: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:12 +0000
Message-ID: <298832.patch.47a59b77347b@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/47a59b77347b7687be02e4740537549be4bd742a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../desktops/budgie/plugins/budgie-extras/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index d75145acfeac..7c9b8a1dc50c 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -72,4 +72,15 @@ in
     isPython = true;
     meta.description = "Count down applet with options";
   };
+
+  budgie-dropby = mkBudgieExtrasPlugin {
+    pluginName = "dropby";
+    moduleName = "budgie_dropby";
+    isPython = true;
+    pythonPath = with python3Packages; [
+      psutil
+      pyudev
+    ];
+    meta.description = "Popup menu for USB drives";
+  };
 }
