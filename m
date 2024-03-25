From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] budgiePlugins.budgie-recentlyused: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:19 +0000
Message-ID: <298832.patch.a243dd3e4d86@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/a243dd3e4d8664d09a713b96cead224fd298ecb1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../desktops/budgie/plugins/budgie-extras/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 1cdbbd2f3a15..56b7c6a87c6c 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -152,4 +152,15 @@ in
     ];
     meta.description = "Quick & Easy Notes";
   };
+
+  budgie-recentlyused = mkBudgieExtrasPlugin {
+    pluginName = "recentlyused";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      libgee
+      libpeas
+    ];
+    meta.description = "Show recently used items";
+  };
 }
