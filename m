From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n/input-method: add option for Gtk2 and Gtk3
Date: Thu, 24 Apr 2025 13:27:05 +0000
Message-ID: <401453.patch.53440690a7d2@nixpkgs.nixlore.dev>
In-Reply-To: <401453@nixpkgs.nixlore.dev>
References: <401453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401453/commits/53440690a7d211f1f68f8179fd2651dee3ed8943
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
index d84be512b39f..884bac80f1b2 100644
--- a/nixos/modules/i18n/input-method/default.nix
+++ b/nixos/modules/i18n/input-method/default.nix
@@ -91,6 +91,12 @@ in
           The input method method package.
         '';
       };
+
+      enableGtk2 = lib.mkEnableOption "Gtk2 support";
+
+      enableGtk3 = lib.mkEnableOption "Gtk3 support" // {
+        default = true;
+      };
     };
   };
 
@@ -98,11 +104,12 @@ in
     warnings =
       lib.optional (cfg.enabled != null)
         "i18n.inputMethod.enabled will be removed in a future release. Please use .type, and .enable = true instead";
-    environment.systemPackages = [
-      cfg.package
-      gtk2_cache
-      gtk3_cache
-    ];
+    environment.systemPackages =
+      [
+        cfg.package
+      ]
+      ++ lib.optional cfg.enableGtk2 gtk2_cache
+      ++ lib.optional cfg.enableGtk3 gtk3_cache;
   };
 
   meta = {
