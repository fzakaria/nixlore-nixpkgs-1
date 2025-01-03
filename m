From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP: nixos/syncthing: manage secrets with vars
Date: Fri, 03 Jan 2025 01:49:06 +0000
Message-ID: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444/commits/e8a6fef875161a0f56fabddc0f38507e47708e27
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncthing.nix  | 18 ++++++++++++++++++
 .../modules/system/vars/on-machine-backend.nix |  8 ++++----
 nixos/modules/system/vars/options.nix          | 17 +++++++++--------
 3 files changed, 31 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 2d32cf451706..443a69bb3eb3 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -621,6 +621,24 @@ in {
 
   config = mkIf cfg.enable {
 
+    vars.generators.syncthing = {
+      files."cert.pem" = {};
+      files."key.pem" = {};
+      files."syncthing.pub".secret = false;
+      runtimeInputs = [
+        pkgs.coreutils
+        pkgs.gnugrep
+        pkgs.syncthing
+      ];
+      script = ''
+        syncthing generate --config "$out"
+        < "$out"/config.xml grep -oP '(?<=<device id=")[^"]+' | uniq > "$out"/syncthing.pub
+      '';
+    };
+
+    config.syncthing.cert = lib.mkIf (config.vars.generators.syncthing.files."cert.pem".path != null) config.vars.generators.syncthing.files."cert.pem".path;
+    config.syncthing.key = lib.mkIf (config.vars.generators.syncthing.files."key.pem".path != null) config.vars.generators.syncthing.files."key.pem".path;
+
     networking.firewall = mkIf cfg.openDefaultPorts {
       allowedTCPPorts = [ 22000 ];
       allowedUDPPorts = [ 21027 22000 ];
diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
index d01025f05ca5..647a19e06a07 100644
--- a/nixos/modules/system/vars/on-machine-backend.nix
+++ b/nixos/modules/system/vars/on-machine-backend.nix
@@ -32,12 +32,12 @@ let
       OUT_DIR=''${OUT_DIR:-${cfg.fileLocation}}
 
       # check if all files are present or all files are missing
-      # if not, they are in an incosistent state and we bail out
+      # if not, they are in an inconsistent state and we bail out
       ${lib.concatMapStringsSep "\n" (gen: ''
         all_files_missing=true
         all_files_present=true
         ${lib.concatMapStringsSep "\n" (file: ''
-          if test -e ${file.path} ; then
+          if test -e ${lib.escapeShellArg file.path} ; then
             all_files_missing=false
           else
             all_files_present=false
@@ -45,7 +45,7 @@ let
         '') (lib.attrValues gen.files)}
 
         if [ $all_files_missing = false ] && [ $all_files_present = false ] ; then
-          echo "Inconsistent state for generator ${gen.name}"
+          echo "Inconsistent state for generator: {gen.name}"
           exit 1
         fi
         if [ $all_files_present = true ] ; then
@@ -108,7 +108,7 @@ let
           ${lib.concatMapStringsSep "\n" (file: ''
             OUT_FILE="$OUT_DIR"/${if file.secret then "secret" else "public"}/${file.generator}/${file.name}
             mkdir -p "$(dirname "$OUT_FILE")"
-            mv "$out"/'${file.name}' "$OUT_FILE"
+            mv "$out"/${file.name} "$OUT_FILE"
           '') (lib.attrValues gen.files)}
           rm -rf "$out"
         fi
diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
index eb52e18bdf15..3c390d06d2f7 100644
--- a/nixos/modules/system/vars/options.nix
+++ b/nixos/modules/system/vars/options.nix
@@ -14,7 +14,7 @@
           A module to be imported in every vars.files.<name> submodule.
           Used by backends to define the `path` attribute.
 
-          Takes the file as an arument and returns maybe an attrset with should at least contain the `path` attribute.
+          Takes the file as an argument and returns maybe an attrset which should at least contain the `path` attribute.
           Can be used to set other file attributes as well, like `value`.
         '';
         default = { };
@@ -31,7 +31,7 @@
         lib.types.submodule (generator: {
           options = {
             name = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
               description = ''
                 The name of the generator.
                 This name will be used to refer to the generator in other generators.
@@ -63,9 +63,9 @@
                   ];
                   options = {
                     name = lib.mkOption {
-                      type = lib.types.str;
+                      type = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
                       description = ''
-                        name of the public fact
+                        name of the generated file
                       '';
                       readOnly = true;
                       default = file.config._module.args.name;
@@ -76,7 +76,7 @@
                         The generator that produces the file.
                         This is the name of another generator.
                       '';
-                      type = lib.types.str;
+                      type = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
                       readOnly = true;
                       internal = true;
                       default = generator.config.name;
@@ -86,7 +86,7 @@
                       description = ''
                         Whether the file should be deployed to the target machine.
 
-                        Enable this if the generated file is only used as an input to other generators.
+                        Disable this if the generated file is only used as an input to other generators.
                       '';
                       type = lib.types.bool;
                       default = true;
@@ -103,7 +103,8 @@
                         The path to the file containing the content of the generated value.
                         This will be set automatically
                       '';
-                      type = lib.types.str;
+                      type = lib.types.nullOr lib.types.str;
+                      default = null;
                     };
                   };
                 })
@@ -124,7 +125,7 @@
                         The name of the prompt.
                         This name will be used to refer to the prompt in the generator script.
                       '';
-                      type = lib.types.str;
+                      type = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
                       default = prompt.config._module.args.name;
                       defaultText = "Name of the prompt";
                     };
