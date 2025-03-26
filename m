From: "Tim Englart" <timenglartdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/recyclarr: add settings configuration option
Date: Wed, 26 Mar 2025 05:17:04 +0000
Message-ID: <393301.patch.8123abf3089a@nixpkgs.nixlore.dev>
In-Reply-To: <393301@nixpkgs.nixlore.dev>
References: <393301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393301/commits/8123abf3089a8569fa6a82b6c159db150ffe865c
X-GitHub-Login: TimEnglart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creates the settings file used by recyclarr, allowing for alternative git repos to be referenced for custom formats
and other services such as logs and notifications

https://recyclarr.dev/wiki/yaml/settings-reference/
---
 nixos/modules/services/misc/recyclarr.nix | 61 ++++++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index 8ee6f3d53546..454037c5ad6b 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -14,6 +14,7 @@ let
   secretsReplacement = utils.genJqSecretsReplacement {
     loadCredential = true;
   } cfg.configuration configPath;
+  settingsPath = "${stateDir}/settings.yml";
 in
 {
   options.services.recyclarr = {
@@ -55,6 +56,61 @@ in
       '';
     };
 
+    settings = lib.mkOption {
+      type = format.type;
+      default = { };
+      example = {
+        enable_ssl_certificate_validation = true;
+        git_path = lib.literalExpression "\${lib.getExe pkgs.git}";
+
+        log_janitor = {
+          max_files = 20;
+        };
+
+        notifications = {
+          verbosity = "normal";
+          apprise = {
+            mode = "stateful";
+            base_url = "http://localhost:8000";
+            key = "recyclarr";
+            tags = "foo bar, baz";
+          };
+        };
+
+        resource_providers = [
+          # Git-based provider (trash-guides or config-templates)
+          {
+            name = "trash_guides";
+            type = "trash-guides";
+            clone_url = "https://github.com/TRaSH-/Guides.git";
+            reference = "master";
+            replace_default = true;
+          }
+          {
+            name = "config-templates";
+            type = "config-templates";
+            clone_url = "https://github.com/recyclarr/config-templates.git";
+            reference = "master";
+            replace_default = true;
+          }
+          # Local directory provider (custom-formats)
+          {
+            name = "my-language-cfs";
+            type = "custom-formats";
+            path = lib.literalExpression "./path/to/custom-radarr-formats";
+            service = "radarr";
+            replace_default = false;
+          }
+        ];
+      };
+      description = ''
+        Recyclarr YAML settings as a Nix attribute set.
+
+        For detailed settings options and examples, see the
+        [official settings reference](https://recyclarr.dev/reference/settings/).
+      '';
+    };
+
     schedule = lib.mkOption {
       type = lib.types.str;
       default = "daily";
@@ -98,7 +154,10 @@ in
     systemd.services.recyclarr = {
       description = "Recyclarr Service";
 
-      preStart = secretsReplacement.script;
+      preStart = ''
+        ${secretsReplacement.script}
+        ${pkgs.coreutils}/bin/ln -fs ${format.generate "settings.yaml" cfg.settings} ${settingsPath}
+      '';
 
       serviceConfig = {
         Type = "oneshot";
