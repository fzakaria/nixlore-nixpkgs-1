From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] budgiePlugins.budgie-app-launcher: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:07 +0000
Message-ID: <298832.patch.e996725d88f4@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/e996725d88f4845737bc14f238fd9495eaaaec7b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix  | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 4253f344d204..3f37d43a1999 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -1,5 +1,21 @@
-{ callPackage }:
+{ callPackage
+, gnome-menus
+}:
 
-{
+let
   mkBudgieExtrasPlugin = callPackage ./mkBudgieExtrasPlugin.nix { };
+in
+
+{
+  inherit mkBudgieExtrasPlugin;
+
+  budgie-app-launcher = mkBudgieExtrasPlugin {
+    pluginName = "app-launcher";
+    moduleName = "AppLauncher";
+    isPython = true;
+    buildInputs = [
+      gnome-menus
+    ];
+    meta.description = "This applet lists your favourite apps";
+  };
 }
