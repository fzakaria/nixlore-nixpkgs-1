From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] budgiePlugins.budgie-wswitcher: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:28 +0000
Message-ID: <298832.patch.5a17ea132546@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/5a17ea13254685953be598aab5a1a2b0b9c6e581
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../desktops/budgie/plugins/budgie-extras/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 12412ec2653b..72ab8b30087b 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -255,4 +255,15 @@ in
     isPython = true;
     meta.description = "Keep track on spent time per workspace";
   };
+
+  budgie-wswitcher = mkBudgieExtrasPlugin {
+    pluginName = "wswitcher";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      libpeas
+      libwnck
+    ];
+    meta.description = "Set a different wallpaper per workspace";
+  };
 }
