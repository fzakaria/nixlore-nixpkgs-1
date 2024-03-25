From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] budgiePlugins.budgie-trash: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:23 +0000
Message-ID: <298832.patch.ae02ce2839c4@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/ae02ce2839c4f3e3bb107669eaa310eff3caad55
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/desktops/budgie/plugins/budgie-extras/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 3de21449a251..08f83ae2dd0f 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -189,4 +189,14 @@ in
     isPython = true;
     meta.description = "Take regular breaks from working";
   };
+
+  budgie-trash = mkBudgieExtrasPlugin {
+    pluginName = "trash";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      libpeas
+    ];
+    meta.description = "Manage items in your trash bin right from the Budgie panel";
+  };
 }
