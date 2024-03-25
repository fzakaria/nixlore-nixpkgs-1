From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] budgiePlugins.budgie-weathershow: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:25 +0000
Message-ID: <298832.patch.0e305e6b6a9b@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/0e305e6b6a9be11cb0eaf13cf110d36e9f3ee004
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 7a146ebc9a03..8415aac69f03 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -10,6 +10,7 @@
 , libnma
 , libnotify
 , libpeas
+, libsoup
 , libwnck
 , networkmanager
 , pantheon
@@ -213,4 +214,17 @@ in
     '';
     meta.description = "Workspace indicator and window list";
   };
+
+  budgie-weathershow = mkBudgieExtrasPlugin {
+    pluginName = "weathershow";
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      json-glib
+      libgee
+      libpeas
+      libsoup
+    ];
+    meta.description = "Show weather & forecast";
+  };
 }
