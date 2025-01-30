From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/firefox: dogfood `addons` option for `languagePacks`
Date: Thu, 30 Jan 2025 06:13:13 +0000
Message-ID: <377900.patch.043b543d0879@nixpkgs.nixlore.dev>
In-Reply-To: <377900@nixpkgs.nixlore.dev>
References: <377900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377900/commits/043b543d087925ffed19ff6b0949697dbb02fd02
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox.nix | 42 +++++++++++++++---------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 0707778d27c4..3e531557f4f1 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -407,27 +407,27 @@ in
         };
 
       # Preferences are converted into a policy
-      programs.firefox.policies = {
-        DisableAppUpdate = true;
-        Preferences = (
-          builtins.mapAttrs (_: value: {
-            Value = value;
-            Status = cfg.preferencesStatus;
-          }) cfg.preferences
-        );
-        ExtensionSettings = lib.mkMerge [
-          (builtins.listToAttrs (
-            builtins.map (
-              lang:
-              lib.attrsets.nameValuePair "langpack-${lang}@firefox.mozilla.org" {
-                installation_mode = "normal_installed";
-                install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
-              }
-            ) cfg.languagePacks
-          ))
-
-          (lib.listToAttrs (map (addon: lib.nameValuePair addon.id addon.settings) cfg.addons))
-        ];
+      programs.firefox = {
+        addons = map (lang: {
+          id = "langpack-${lang}@firefox.mozilla.org";
+          settings = {
+            installation_mode = "normal_installed";
+            install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
+          };
+        }) cfg.languagePacks;
+
+        policies = {
+          DisableAppUpdate = true;
+          Preferences = (
+            builtins.mapAttrs (_: value: {
+              Value = value;
+              Status = cfg.preferencesStatus;
+            }) cfg.preferences
+          );
+          ExtensionSettings = lib.listToAttrs (
+            map (addon: lib.nameValuePair addon.id addon.settings) cfg.addons
+          );
+        };
       };
     };
 
