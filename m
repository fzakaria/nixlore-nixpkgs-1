From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/lemurs: make lemurs pam module a substack of login
Date: Wed, 22 Jul 2026 00:00:13 +0000
Message-ID: <544377.patch.fe08ca5a2976@nixpkgs.nixlore.dev>
In-Reply-To: <544377@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377/commits/fe08ca5a2976878164a3c0816737c47ba357051e
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722000013.ieRv-wKRQnZJ2Vb_J4pOCguJln3bY271gCeBQNbFbqM@z>

---
 .../services/display-managers/lemurs.nix      | 47 ++++++++++++++++---
 1 file changed, 41 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index 1de0032ced24..76ba0ed1abc2 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -2,11 +2,23 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
   cfg = config.services.displayManager.lemurs;
   settingsFormat = pkgs.formats.toml { };
+
+  inheritRules =
+    rules:
+    lib.mapAttrs (
+      _: rule:
+      # `name` and `args` are internal and read only (recomputed from `settings` by the submodule)
+      removeAttrs rule [
+        "name"
+        "args"
+      ]
+    ) rules;
 in
 {
   imports = [
@@ -57,12 +69,35 @@ in
     ];
 
     security.pam.services.lemurs = {
-      unixAuth = true;
-      startSession = true;
-      # See https://github.com/coastalwhite/lemurs/issues/166
-      setLoginUid = false;
-      enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
-      oo7.enable = lib.mkDefault config.services.oo7.enable;
+      useDefaultRules = false;
+      rules = {
+        auth = utils.pam.autoOrderRules [
+          {
+            name = "login";
+            control = "substack";
+            modulePath = "login";
+          }
+        ];
+        account = utils.pam.autoOrderRules [
+          {
+            name = "login";
+            control = "include";
+            modulePath = "login";
+          }
+        ];
+        password = utils.pam.autoOrderRules [
+          {
+            name = "login";
+            control = "substack";
+            modulePath = "login";
+          }
+        ];
+        # Inherit login's session stack minus pam_loginuid
+        # See https://github.com/coastalwhite/lemurs/issues/166
+        session = inheritRules (
+          lib.filterAttrs (name: _: name != "loginuid") config.security.pam.services.login.rules.session
+        );
+      };
     };
 
     environment.systemPackages = [ cfg.package ];
