From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] budgiePlugins.budgie-visualspace: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:24 +0000
Message-ID: <298832.patch.60b8c8efd9b2@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/60b8c8efd9b2839a1e99e96ddef29121df187d9a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 08f83ae2dd0f..7a146ebc9a03 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -199,4 +199,18 @@ in
     ];
     meta.description = "Manage items in your trash bin right from the Budgie panel";
   };
+
+  budgie-visualspace = mkBudgieExtrasPlugin {
+    pluginName = "visualspace";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      libpeas
+      libwnck
+    ];
+    postPatch = ''
+      patchShebangs budgie-visualspace/data/subst.py
+    '';
+    meta.description = "Workspace indicator and window list";
+  };
 }
