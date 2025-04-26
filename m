From: =?utf-8?q?Jo=C3=A3o_Nogueira?= <22820003+c4f3z1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/rush: remove `wrap` option
Date: Sat, 26 Apr 2025 14:17:59 +0000
Message-ID: <402045.patch.52b567c09ce1@nixpkgs.nixlore.dev>
In-Reply-To: <402045@nixpkgs.nixlore.dev>
References: <402045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402045/commits/52b567c09ce111ee251cfffa374699dba018a28f
X-GitHub-Login: c4f3z1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rush will only run properly through a wrapper. It should be enforced instead of optional.

https://discourse.nixos.org/t/63356
---
 nixos/modules/programs/rush.nix | 81 +++++++++++++--------------------
 1 file changed, 32 insertions(+), 49 deletions(-)

diff --git a/nixos/modules/programs/rush.nix b/nixos/modules/programs/rush.nix
index 782e6da2c2a3..14aa647f8cb5 100644
--- a/nixos/modules/programs/rush.nix
+++ b/nixos/modules/programs/rush.nix
@@ -48,62 +48,45 @@ in
       type = either shellPackage path;
 
       description = ''
-        The resolved shell path that users can inherit to set `rush` as their login shell.
+        The resolved shell/wrapper path that users can inherit to set `rush` as their login shell.
         This is a convenience option for use in user definitions. Example:
           `users.users.alice = { inherit (config.programs.rush) shell; ... };`
       '';
     };
-
-    wrap = lib.mkOption {
-      type = bool;
-      default = config.security.enableWrappers;
-      defaultText = lib.literalExpression "config.security.enableWrappers";
-
-      description = ''
-        Whether to wrap the `rush` binary with a SUID-enabled wrapper.
-        This is required if {option}`security.enableWrappers` is enabled in your configuration.
-      '';
-    };
   };
 
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      (lib.mkIf cfg.wrap {
-        security.wrappers.rush = lib.mkDefault {
-          group = "root";
-          owner = "root";
-          permissions = "u+rx,g+x,o+x";
-          setgid = false;
-          setuid = true;
-          source = lib.getExe cfg.package;
-        };
-      })
+  config = lib.mkIf cfg.enable {
+    programs.rush.shell = config.security.wrapperDir + "/rush";
 
-      {
-        programs.rush.shell = if cfg.wrap then config.security.wrapperDir + "/rush" else cfg.package;
+    environment = {
+      shells = [ cfg.shell ];
+      systemPackages = [ cfg.package ];
 
-        environment = {
-          shells = [ cfg.shell ];
-          systemPackages = [ cfg.package ];
+      etc."rush.rc".text =
+        lib.pipe
+          [
+            "# This file was created by the module `programs.rush`;"
+            "rush 2.0"
+            (lib.optionalString (cfg.global != "") "global\n${indent cfg.global}")
+            (lib.optionals (cfg.rules != { }) (
+              lib.mapAttrsToList (name: content: "rule ${name}\n${indent content}") cfg.rules
+            ))
+          ]
+          [
+            (lib.flatten)
+            (builtins.filter (line: line != ""))
+            (builtins.concatStringsSep "\n\n")
+            (lib.mkDefault)
+          ];
+    };
 
-          etc."rush.rc".text =
-            lib.pipe
-              [
-                "# This file was created by the module `programs.rush`;"
-                "rush 2.0"
-                (lib.optionalString (cfg.global != "") "global\n${indent cfg.global}")
-                (lib.optionals (cfg.rules != { }) (
-                  lib.mapAttrsToList (name: content: "rule ${name}\n${indent content}") cfg.rules
-                ))
-              ]
-              [
-                (lib.flatten)
-                (builtins.filter (line: line != ""))
-                (builtins.concatStringsSep "\n\n")
-                (lib.mkDefault)
-              ];
-        };
-      }
-    ]
-  );
+    security.wrappers.rush = lib.mkDefault {
+      group = "root";
+      owner = "root";
+      permissions = "u+rx,g+x,o+x";
+      setgid = false;
+      setuid = true;
+      source = lib.getExe cfg.package;
+    };
+  };
 }
