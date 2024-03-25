From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] budgiePlugins.budgie-fuzzyclock: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:13 +0000
Message-ID: <298832.patch.648f44a2d91c@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/648f44a2d91c4f707e781e2b778b6681abc8ae3a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/desktops/budgie/plugins/budgie-extras/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 7c9b8a1dc50c..557c36f3edac 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -83,4 +83,14 @@ in
     ];
     meta.description = "Popup menu for USB drives";
   };
+
+  budgie-fuzzyclock = mkBudgieExtrasPlugin {
+    pluginName = "fuzzyclock";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      libpeas
+    ];
+    meta.description = "Time of day in fuzzy way";
+  };
 }
