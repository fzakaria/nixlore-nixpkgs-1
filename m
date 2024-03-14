From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/yazi: support plugins and flavors
Date: Thu, 14 Mar 2024 10:41:40 +0000
Message-ID: <295846.patch.4826bc455d57@nixpkgs.nixlore.dev>
In-Reply-To: <295846@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846/commits/4826bc455d57af7cd75049ba3bf2f6a414a277bf
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/yazi.nix | 61 ++++++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
index 5905f2afb946..cfb26c01bfab 100644
--- a/nixos/modules/programs/yazi.nix
+++ b/nixos/modules/programs/yazi.nix
@@ -5,7 +5,9 @@ let
 
   settingsFormat = pkgs.formats.toml { };
 
-  names = [ "yazi" "theme" "keymap" ];
+  files = [ "yazi" "theme" "keymap" ];
+
+  dirs = [ "plugins" "flavors" ];
 in
 {
   options.programs.yazi = {
@@ -15,7 +17,7 @@ in
 
     settings = lib.mkOption {
       type = with lib.types; submodule {
-        options = lib.listToAttrs (map
+        options = (lib.listToAttrs (map
           (name: lib.nameValuePair name (lib.mkOption {
             inherit (settingsFormat) type;
             default = { };
@@ -25,24 +27,73 @@ in
               See https://yazi-rs.github.io/docs/configuration/${name}/ for documentation.
             '';
           }))
-          names);
+          files));
       };
       default = { };
       description = ''
         Configuration included in `$YAZI_CONFIG_HOME`.
       '';
     };
+
+    initLua = lib.mkOption {
+      type = with lib.types; nullOr path;
+      default = null;
+      description = ''
+        The init.lua for Yazi itself.
+      '';
+    };
+
+  } // (lib.listToAttrs (map
+    (name: lib.nameValuePair name (lib.mkOption {
+      type = with lib.types; attrsOf (oneOf [ path package ]);
+      default = { };
+      description = ''
+        Lua plugins.
+
+        See https://yazi-rs.github.io/docs/${name}/overview/ for documentation.
+      '';
+    }))
+    dirs)
+  );
+
+    flavors = lib.mkOption {
+      type = with lib.types; attrsOf (oneOf [ path package ]);
+      default = { };
+      description = ''
+        Pre-made themes.
+
+        See https://yazi-rs.github.io/docs/flavors/overview/ for documentation.
+      '';
+      example = lib.literalExpression ''
+        {
+          foo = ./foo;
+          bar = pkgs.bar;
+        }
+      '';
+    };
+
   };
 
   config = lib.mkIf cfg.enable {
     environment = {
       systemPackages = [ cfg.package ];
       variables.YAZI_CONFIG_HOME = "/etc/yazi/";
-      etc = lib.attrsets.mergeAttrsList (map
+      etc = (lib.attrsets.mergeAttrsList (map
         (name: lib.optionalAttrs (cfg.settings.${name} != { }) {
           "yazi/${name}.toml".source = settingsFormat.generate "${name}.toml" cfg.settings.${name};
         })
-        names);
+        files)) // (lib.attrsets.mergeAttrsList (map
+        (dir:
+          if cfg.${dir} != { } then
+            (lib.mapAttrs'
+              (name: value: lib.nameValuePair "yazi/${dir}/${name}" { source = value; })
+              cfg.${dir}) else {
+            # Yazi checks the directories. If they don't exist it tries to create them and then crashes.
+            "yazi/${dir}".source = pkgs.emptyDirectory;
+          })
+        dirs)) // lib.optionalAttrs (cfg.initLua != null) {
+        "yazi/init.lua".source = cfg.initLua;
+      };
     };
   };
   meta = {
