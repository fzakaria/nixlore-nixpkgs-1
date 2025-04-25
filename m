From: "lordkekz" <lordkekz@lkekz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncthing: Add apiKeyFile option (#401745)
Date: Fri, 25 Apr 2025 21:54:28 +0000
Message-ID: <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
In-Reply-To: <401900@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900/commits/32dc2cc9c068f672ae07567764cdabe28c0b3fdc
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncthing.nix | 26 +++++++++++++++++++
 nixos/tests/syncthing/init.nix                |  4 ++-
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 97893d2fccb5..6538049aca9e 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -342,6 +342,16 @@ let
         ${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}" | tr -d "\n" > "$RUNTIME_DIRECTORY/password_bcrypt"
         curl -X PATCH --variable "pw_bcrypt@$RUNTIME_DIRECTORY/password_bcrypt" --expand-json '{ "password": "{{pw_bcrypt}}" }' ${curlAddressArgs "/rest/config/gui"}
       '')
+    + (lib.optionalString (cfg.apiKeyFile != null) ''
+        # apiKey is part of gui section. We need to merge it because
+        # otherwise the other gui options would get cleared.
+        initial_guiConfig=$(echo ${
+          lib.escapeShellArg (builtins.toJSON (if cleanedConfig ? gui then cleanedConfig.gui else { }))
+        })
+        echo $initial_guiConfig \
+          | ${jq} --rawfile apiKey ${lib.escapeShellArg cfg.apiKeyFile} '.apiKey = ($apiKey | trim)' \
+          | curl --json @- -X PUT ${curlAddressArgs "/rest/config/gui"}
+      '')
     + ''
       # restart Syncthing if required
       if curl ${curlAddressArgs "/rest/config/restart-required"} |
@@ -384,6 +394,16 @@ in
         '';
       };
 
+      apiKeyFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          Path to a text file containing the API key to set in syncthing.
+          Use this instead of `settings.gui.apiKey` to avoid
+          leaking the plaintext key to the Nix store.
+        '';
+      };
+
       overrideDevices = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -960,6 +980,12 @@ in
           Please use only one of services.syncthing.settings.gui.password or services.syncthing.guiPasswordFile.
         '';
       }
+      {
+        assertion = (lib.hasAttrByPath [ "gui" "apiKey" ] cfg.settings) -> cfg.apiKeyFile == null;
+        message = ''
+          Please use only one of services.syncthing.settings.gui.apiKey and services.syncthing.apiKeyFile.
+        '';
+      }
     ];
 
     networking.firewall = lib.mkIf cfg.openDefaultPorts {
diff --git a/nixos/tests/syncthing/init.nix b/nixos/tests/syncthing/init.nix
index f545badd1cb2..43582e482a9b 100644
--- a/nixos/tests/syncthing/init.nix
+++ b/nixos/tests/syncthing/init.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 let
 
   testId = "7CFNTQM-IMTJBHJ-3UWRDIU-ZGQJFR6-VCXZ3NB-XUH3KZO-N52ITXR-LAIYUAU";
@@ -14,6 +14,7 @@ in
   containers.machine = {
     services.syncthing = {
       enable = true;
+      apiKeyFile = "${pkgs.writeText "syncthing-init-test-apiKeyFile" "theNewCustomApiKey"}";
       settings.devices.testDevice = {
         id = testId;
       };
@@ -32,5 +33,6 @@ in
     t.assertIn("testFolder", config, "Test Folder Missing")
     t.assertIn("${testId}", config, "Test ID Missing")
     t.assertIn("guiUser", config, "GUI User Missing")
+    t.assertIn("theNewCustomApiKey", config, "Wrong API Key")
   '';
 }
