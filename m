From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] budgiePlugins.budgie-window-shuffler: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:26 +0000
Message-ID: <298832.patch.5dbf992598ff@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/5dbf992598ff4316e7d51740afb41ed8e8a85f12
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/plugins/budgie-extras/default.nix  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 8415aac69f03..6c0fd325d98e 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -227,4 +227,24 @@ in
     ];
     meta.description = "Show weather & forecast";
   };
+
+  # FIXME: The applet loads but it does not work, needs budgie-extras daemon
+  budgie-window-shuffler = mkBudgieExtrasPlugin {
+    pluginName = "window-shuffler";
+    nativeBuildInputs = [
+      appstream
+    ];
+    buildInputs = [
+      budgie.budgie-desktop
+      gtk3
+      libpeas
+      libnotify
+      libwnck
+    ];
+    postPatch = ''
+      patchShebangs budgie-window-shuffler/data/subst.py
+      substituteInPlace budgie-window-shuffler/applet/meson.build --replace "/usr" "$out"
+    '';
+    meta.description = "Place a window in a predefined layout";
+  };
 }
