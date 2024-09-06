From: "xyven1" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: add serviceDefaults
Date: Fri, 06 Sep 2024 21:14:51 +0000
Message-ID: <340197.patch.43101d97e277@nixpkgs.nixlore.dev>
In-Reply-To: <340197@nixpkgs.nixlore.dev>
References: <340197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340197/commits/43101d97e27701aaed321e3e37c27e58200521ed
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  3 ++
 nixos/modules/security/pam.nix                | 38 +++++++++++++++----
 2 files changed, 33 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index dd2db8de5a33..1883e591a43e 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -25,6 +25,9 @@
 - `hardware.display` is a new module implementing workarounds for misbehaving monitors
   through setting up custom EDID files and forcing kernel/framebuffer modes.
 
+- `security.pam.serviceDefaults` is a new way to configure the default PAM modules for all services, providing a
+  simple way to only use a pam module for one specific service.
+
 - A new display-manager `services.displayManager.ly` was added.
   It is a tui based replacement of sddm and lightdm for window manager users.
   Users can use it by `services.displayManager.ly.enable` and config it by
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 2ff08cbfde81..6279895b0332 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -98,13 +98,9 @@ let
   package = config.security.pam.package;
   parentConfig = config;
 
-  pamOpts = { config, name, ... }: let cfg = config; in let config = parentConfig; in {
-
-    imports = [
-      (lib.mkRenamedOptionModule [ "enableKwallet" ] [ "kwallet" "enable" ])
-    ];
-
-    options = {
+  pamOpts = default: {config, name, ...}: let cfg = config; in let
+    config = parentConfig;
+    configDefaults = {
 
       name = lib.mkOption {
         example = "sshd";
@@ -585,6 +581,24 @@ let
       };
 
     };
+  in {
+    imports = [
+      (lib.mkRenamedOptionModule [ "enableKwallet" ] [ "kwallet" "enable" ])
+    ];
+
+    options =
+      if default
+      then configDefaults
+      else lib.mapAttrsRecursiveCond
+        (as: !(lib.isOption as))
+        (path: value:
+          if lib.isOption value && builtins.hasAttr "default" value
+          then value // {
+            default = lib.attrByPath path (throw "Service default does not exist") config.security.pam.serviceDefaults;
+            defaultText = lib.literalExpression "config.security.pam.serviceDefaults.${lib.concatStringsSep "." path}";
+          }
+          else value)
+        configDefaults;
 
     # The resulting /etc/pam.d/* file contents are verified in
     # nixos/tests/pam/pam-file-contents.nix. Please update tests there when
@@ -1008,9 +1022,17 @@ in
      '';
     };
 
+    security.pam.serviceDefaults = lib.mkOption {
+      default = {};
+      type = lib.types.submodule (pamOpts true);
+      description = ''
+        This option defines the default PAM service configuration.
+      '';
+    };
+
     security.pam.services = lib.mkOption {
       default = {};
-      type = with lib.types; attrsOf (submodule pamOpts);
+      type = with lib.types; attrsOf (submodule (pamOpts false));
       description = ''
           This option defines the PAM services.  A service typically
           corresponds to a program that uses PAM,
