From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/firefox: add `addons` option
Date: Thu, 30 Jan 2025 06:13:12 +0000
Message-ID: <377900.patch.a7c50fb42577@nixpkgs.nixlore.dev>
In-Reply-To: <377900@nixpkgs.nixlore.dev>
References: <377900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377900/commits/a7c50fb42577a3b88a5ef84520a598d683cd1b09
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/programs/firefox.nix            | 100 ++++++++++++++++--
 2 files changed, 93 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index a0058d668277..afcd317ed053 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -454,6 +454,8 @@
 
 - `programs.fzf.keybindings` now supports the fish shell.
 
+- `programs.firefox` now allows configuring addons with [`programs.firefox.addons`](options.html#opt-programs.firefox.addons).
+
 - `gerbera` now has wavpack support.
 
 - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 8229affb1ad9..0707778d27c4 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -62,6 +62,60 @@ let
       package = pkgs.uget-integrator;
     };
   };
+
+  addonsSubmodule = lib.types.submodule (
+    { config, ... }:
+    {
+      options = {
+        id = lib.mkOption {
+          type = lib.types.str;
+          description = "Addon ID from addons.mozilla.org";
+          example = "uBlock0@raymondhill.net";
+        };
+
+        settings = lib.mkOption {
+          type = lib.types.submodule {
+            freeformType = policyFormat.type;
+
+            options = {
+              installation_mode = lib.mkOption {
+                type = lib.types.enum [
+                  "allowed"
+                  "blocked"
+                  "force_installed"
+                  "normal_installed"
+                ];
+                default = "normal_installed";
+                description = ''
+                  Installation mode for the addon.
+                  See <link xlink:href="https://mozilla.github.io/policy-templates/#extensionsettings"/>.
+                '';
+              };
+
+              install_url = lib.mkOption {
+                type = lib.types.str;
+                default = "https://addons.mozilla.org/firefox/downloads/latest/${config.id}/latest.xpi";
+                defaultText = lib.literalExpression ''
+                  "https://addons.mozilla.org/firefox/downloads/latest/''${id}/latest.xpi"
+                '';
+                description = ''
+                  URL indicating where Firefox can download a force_installed or normal_installed extension.
+                  See <link xlink:href="https://mozilla.github.io/policy-templates/#extensionsettings"/>.
+                '';
+                example = "https://addons.mozilla.org/firefox/downloads/file/4412673/ublock_origin-1.62.0.xpi";
+              };
+            };
+          };
+          default = { };
+          description = ''
+            Configuration for the `ExtensionSettings` policy
+            described at
+            <link xlink:href="https://mozilla.github.io/policy-templates/#extensionsettings"/>.
+          '';
+        };
+      };
+    }
+  );
 in
 {
   options.programs.firefox = {
@@ -87,6 +141,30 @@ in
       description = "Arguments to pass to Firefox wrapper";
     };
 
+    addons = lib.mkOption {
+      type = lib.types.listOf addonsSubmodule;
+      default = { };
+      description = ''
+        List of addon IDs from addons.mozilla.org or configuration
+        for the `ExtensionSettings` policy described at
+        <link xlink:href="https://mozilla.github.io/policy-templates/#extensionsettings"/>.
+      '';
+      example = lib.literalExpression ''
+        [
+          # uBlock Origin
+          {
+            id = "uBlock0@raymondhill.net";
+            settings = {
+              installation_mode = "force_installed";
+            };
+          }
+
+          # Bitwarden
+          { id = "{446900e4-71c2-419f-a6a7-df9c091e268b}"; }
+        ]
+      '';
+    };
+
     policies = lib.mkOption {
       type = policyFormat.type;
       default = { };
@@ -337,15 +415,19 @@ in
             Status = cfg.preferencesStatus;
           }) cfg.preferences
         );
-        ExtensionSettings = builtins.listToAttrs (
-          builtins.map (
-            lang:
-            lib.attrsets.nameValuePair "langpack-${lang}@firefox.mozilla.org" {
-              installation_mode = "normal_installed";
-              install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
-            }
-          ) cfg.languagePacks
-        );
+        ExtensionSettings = lib.mkMerge [
+          (builtins.listToAttrs (
+            builtins.map (
+              lang:
+              lib.attrsets.nameValuePair "langpack-${lang}@firefox.mozilla.org" {
+                installation_mode = "normal_installed";
+                install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
+              }
+            ) cfg.languagePacks
+          ))
+
+          (lib.listToAttrs (map (addon: lib.nameValuePair addon.id addon.settings) cfg.addons))
+        ];
       };
     };
 
