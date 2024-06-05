From: "fred21O4" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] move tmpfilesSettings type to systemd-types.nix
Date: Wed, 05 Jun 2024 08:15:55 +0000
Message-ID: <317383.patch.400bf3346083@nixpkgs.nixlore.dev>
In-Reply-To: <317383@nixpkgs.nixlore.dev>
References: <317383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317383/commits/400bf33460837a96b9ba097d8e2bff0dcdea58fc
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-types.nix                   | 78 ++++++++++++++++++
 .../modules/system/boot/systemd/tmpfiles.nix  | 78 +-----------------
 nixos/modules/system/boot/systemd/user.nix    | 81 +------------------
 3 files changed, 82 insertions(+), 155 deletions(-)

diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
index f3bc8e06d9cb..b12cdac775e6 100644
--- a/nixos/lib/systemd-types.nix
+++ b/nixos/lib/systemd-types.nix
@@ -50,6 +50,7 @@ let
     nullOr
     path
     submodule
+    str
     ;
 in
 
@@ -117,4 +118,81 @@ in
       );
     };
   }));
+
+  tmpfilesSettings = attrsOf (attrsOf (attrsOf (submodule ({ name, config, ... }: {
+    options.type = mkOption {
+      type = str;
+      default = name;
+      example = "d";
+      description = ''
+        The type of operation to perform on the file.
+
+        The type consists of a single letter and optionally one or more
+        modifier characters.
+
+        Please see the upstream documentation for the available types and
+        more details:
+        <https://www.freedesktop.org/software/systemd/man/tmpfiles.d>
+      '';
+    };
+    options.mode = mkOption {
+      type = str;
+      default = "-";
+      example = "0755";
+      description = ''
+        The file access mode to use when creating this file or directory.
+      '';
+    };
+    options.user = mkOption {
+      type = str;
+      default = "-";
+      example = "root";
+      description = ''
+        The user of the file.
+
+        This may either be a numeric ID or a user/group name.
+
+        If omitted or when set to `"-"`, the user and group of the user who
+        invokes systemd-tmpfiles is used.
+      '';
+    };
+    options.group = mkOption {
+      type = str;
+      default = "-";
+      example = "root";
+      description = ''
+        The group of the file.
+
+        This may either be a numeric ID or a user/group name.
+
+        If omitted or when set to `"-"`, the user and group of the user who
+        invokes systemd-tmpfiles is used.
+      '';
+    };
+    options.age = mkOption {
+      type = str;
+      default = "-";
+      example = "10d";
+      description = ''
+        Delete a file when it reaches a certain age.
+
+        If a file or directory is older than the current time minus the age
+        field, it is deleted.
+
+        If set to `"-"` no automatic clean-up is done.
+      '';
+    };
+    options.argument = mkOption {
+      type = str;
+      default = "";
+      example = "";
+      description = ''
+        An argument whose meaning depends on the type of operation.
+
+        Please see the upstream documentation for the meaning of this
+        parameter in different situations:
+        <https://www.freedesktop.org/software/systemd/man/tmpfiles.d>
+      '';
+    };
+  }))));
 }
diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index ded13728017d..ffc927009da5 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -1,6 +1,7 @@
 { config, lib, pkgs, utils, ... }:
 
 with lib;
+with utils;
 
 let
   cfg = config.systemd.tmpfiles;
@@ -38,82 +39,7 @@ in
         };
       };
       default = {};
-      type = types.attrsOf (types.attrsOf (types.attrsOf (types.submodule ({ name, config, ... }: {
-        options.type = mkOption {
-          type = types.str;
-          default = name;
-          example = "d";
-          description = ''
-            The type of operation to perform on the file.
-
-            The type consists of a single letter and optionally one or more
-            modifier characters.
-
-            Please see the upstream documentation for the available types and
-            more details:
-            <https://www.freedesktop.org/software/systemd/man/tmpfiles.d>
-          '';
-        };
-        options.mode = mkOption {
-          type = types.str;
-          default = "-";
-          example = "0755";
-          description = ''
-            The file access mode to use when creating this file or directory.
-          '';
-        };
-        options.user = mkOption {
-          type = types.str;
-          default = "-";
-          example = "root";
-          description = ''
-            The user of the file.
-
-            This may either be a numeric ID or a user/group name.
-
-            If omitted or when set to `"-"`, the user and group of the user who
-            invokes systemd-tmpfiles is used.
-          '';
-        };
-        options.group = mkOption {
-          type = types.str;
-          default = "-";
-          example = "root";
-          description = ''
-            The group of the file.
-
-            This may either be a numeric ID or a user/group name.
-
-            If omitted or when set to `"-"`, the user and group of the user who
-            invokes systemd-tmpfiles is used.
-          '';
-        };
-        options.age = mkOption {
-          type = types.str;
-          default = "-";
-          example = "10d";
-          description = ''
-            Delete a file when it reaches a certain age.
-
-            If a file or directory is older than the current time minus the age
-            field, it is deleted.
-
-            If set to `"-"` no automatic clean-up is done.
-          '';
-        };
-        options.argument = mkOption {
-          type = types.str;
-          default = "";
-          example = "";
-          description = ''
-            An argument whose meaning depends on the type of operation.
-
-            Please see the upstream documentation for the meaning of this
-            parameter in different situations:
-            <https://www.freedesktop.org/software/systemd/man/tmpfiles.d>
-          '';
-        };
-      }))));
+      type = systemdUtils.types.tmpfilesSettings;
     };
 
     systemd.tmpfiles.packages = mkOption {
diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index b40938d6fbc3..ff96fac2f7a0 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -73,83 +73,6 @@ let
         '';
       }
     ) settings;
-
-  tmpfilesSettingsType = types.attrsOf (types.attrsOf (types.attrsOf (types.submodule ({ name, config, ... }: {
-    options.type = mkOption {
-      type = types.str;
-      default = name;
-      example = "d";
-      description = ''
-        The type of operation to perform on the file.
-
-        The type consists of a single letter and optionally one or more
-        modifier characters.
-
-        Please see the upstream documentation for the available types and
-        more details:
-        <https://www.freedesktop.org/software/systemd/man/tmpfiles.d>
-      '';
-    };
-    options.mode = mkOption {
-      type = types.str;
-      default = "-";
-      example = "0755";
-      description = ''
-        The file access mode to use when creating this file or directory.
-      '';
-    };
-    options.user = mkOption {
-      type = types.str;
-      default = "-";
-      example = "root";
-      description = ''
-        The user of the file.
-
-        This may either be a numeric ID or a user/group name.
-
-        If omitted or when set to `"-"`, the user and group of the user who
-        invokes systemd-tmpfiles is used.
-      '';
-    };
-    options.group = mkOption {
-      type = types.str;
-      default = "-";
-      example = "root";
-      description = ''
-        The group of the file.
-
-        This may either be a numeric ID or a user/group name.
-
-        If omitted or when set to `"-"`, the user and group of the user who
-        invokes systemd-tmpfiles is used.
-      '';
-    };
-    options.age = mkOption {
-      type = types.str;
-      default = "-";
-      example = "10d";
-      description = ''
-        Delete a file when it reaches a certain age.
-
-        If a file or directory is older than the current time minus the age
-        field, it is deleted.
-
-        If set to `"-"` no automatic clean-up is done.
-      '';
-    };
-    options.argument = mkOption {
-      type = types.str;
-      default = "";
-      example = "";
-      description = ''
-        An argument whose meaning depends on the type of operation.
-
-        Please see the upstream documentation for the meaning of this
-        parameter in different situations:
-        <https://www.freedesktop.org/software/systemd/man/tmpfiles.d>
-      '';
-    };
-  }))));
 in
 {
   options = {
@@ -235,7 +158,7 @@ in
             };
           };
         };
-        type = tmpfilesSettingsType;
+        type = systemdUtils.types.tmpfilesSettings;
       };
 
       users = mkOption {
@@ -275,7 +198,7 @@ in
                   };
                 };
               };
-              type = tmpfilesSettingsType;
+              type = systemdUtils.types.tmpfilesSettings;
             };
           };
         });
