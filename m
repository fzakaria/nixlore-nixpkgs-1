From: "Rua" <ruawhitepaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/fish: add functions setting
Date: Tue, 28 Jan 2025 17:13:10 +0000
Message-ID: <377595.patch.5ec689f141ad@nixpkgs.nixlore.dev>
In-Reply-To: <377595@nixpkgs.nixlore.dev>
References: <377595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377595/commits/5ec689f141ad5b5bafb63f85743bc8a44ccd80a5
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken from https://github.com/nix-community/home-manager/blob/e1ae908bcc30af792b0bb0a52e53b03d2577255e/modules/programs/fish.nix
---
 nixos/modules/programs/fish.nix | 174 ++++++++++++++++++++++++++++++++
 1 file changed, 174 insertions(+)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 5b5f8dd3bd31..500f4546f7be 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -38,6 +38,127 @@ let
       nativeBuildInputs = [ pkgs.babelfish ];
     } "babelfish < ${path} > $out;";
 
+  fishIndent =
+    name: text:
+    pkgs.runCommand name {
+      nativeBuildInputs = [ cfg.package ];
+      inherit text;
+      passAsFile = [ "text" ];
+    } "env HOME=$(mktemp -d) fish_indent < $textPath > $out";
+
+  functionModule = lib.types.submodule {
+    options = {
+      body = lib.mkOption {
+        type = lib.types.lines;
+        description = ''
+          The function body.
+        '';
+      };
+
+      argumentNames = lib.mkOption {
+        type = with lib.types; nullOr (either str (listOf str));
+        default = null;
+        description = ''
+          Assigns the value of successive command line arguments to the names
+          given.
+        '';
+      };
+
+      description = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          A description of what the function does, suitable as a completion
+          description.
+        '';
+      };
+
+      wraps = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Causes the function to inherit completions from the given wrapped
+          command.
+        '';
+      };
+
+      onEvent = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Tells fish to run this function when the specified named event is
+          emitted. Fish internally generates named events e.g. when showing the
+          prompt.
+        '';
+      };
+
+      onVariable = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Tells fish to run this function when the specified variable changes
+          value.
+        '';
+      };
+
+      onJobExit = lib.mkOption {
+        type = with lib.types; nullOr (either str int);
+        default = null;
+        description = ''
+          Tells fish to run this function when the job with the specified group
+          ID exits. Instead of a PID, the stringer `caller` can
+          be specified. This is only legal when in a command substitution, and
+          will result in the handler being triggered by the exit of the job
+          which created this command substitution.
+        '';
+      };
+
+      onProcessExit = lib.mkOption {
+        type = with lib.types; nullOr (either str int);
+        default = null;
+        example = "$fish_pid";
+        description = ''
+          Tells fish to run this function when the fish child process with the
+          specified process ID exits. Instead of a PID, for backwards
+          compatibility, `%self` can be specified as an alias
+          for `$fish_pid`, and the function will be run when
+          the current fish instance exits.
+        '';
+      };
+
+      onSignal = lib.mkOption {
+        type = with lib.types; nullOr (either str int);
+        default = null;
+        example = [
+          "SIGHUP"
+          "HUP"
+          1
+        ];
+        description = ''
+          Tells fish to run this function when the specified signal is
+          delievered. The signal can be a signal number or signal name.
+        '';
+      };
+
+      noScopeShadowing = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Allows the function to access the variables of calling functions.
+        '';
+      };
+
+      inheritVariable = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Snapshots the value of the specified variable and defines a local
+          variable with that same name and value when the function is defined.
+        '';
+      };
+    };
+  };
+
 in
 
 {
@@ -142,6 +263,24 @@ in
         type = lib.types.lines;
       };
 
+      functions = lib.mkOption {
+        type = with lib.types; attrsOf (either lines functionModule);
+        default = { };
+        example = ''
+          {
+            __fish_command_not_found_handler = {
+              body = "__fish_default_command_not_found_handler $argv[1]";
+              onEvent = "fish_command_not_found";
+            };
+
+            gitignore = "curl -sL https://www.gitignore.io/api/$argv";
+          }
+        '';
+        description = ''
+          Basic functions to add to fish. For more information see
+          <https://fishshell.com/docs/current/cmds/function.html>.
+        '';
+      };
     };
 
   };
@@ -239,6 +378,41 @@ in
       '';
       }
 
+      {
+        etc = lib.mapAttrs' (name: def: {
+          name = "fish/functions/${name}.fish";
+          value = {
+            source =
+              let
+                modifierStr = n: v: lib.optional (v != null) ''--${n}="${toString v}"'';
+                modifierStrs = n: v: lib.optional (v != null) "--${n}=${toString v}";
+                modifierBool = n: v: lib.optional (v != null && v) "--${n}";
+
+                mods =
+                  with def;
+                  modifierStr "description" description
+                  ++ modifierStr "wraps" wraps
+                  ++ modifierStr "on-event" onEvent
+                  ++ modifierStr "on-variable" onVariable
+                  ++ modifierStr "on-job-exit" onJobExit
+                  ++ modifierStr "on-process-exit" onProcessExit
+                  ++ modifierStr "on-signal" onSignal
+                  ++ modifierBool "no-scope-shadowing" noScopeShadowing
+                  ++ modifierStr "inherit-variable" inheritVariable
+                  ++ modifierStrs "argument-names" argumentNames;
+
+                modifiers = if lib.isAttrs def then " ${toString mods}" else "";
+                body = if lib.isAttrs def then def.body else def;
+              in
+              fishIndent "${name}.fish" ''
+                function ${name}${modifiers}
+                  ${lib.strings.removeSuffix "\n" body}
+                end
+              '';
+          };
+        }) cfg.functions;
+      }
+
       {
         etc."fish/generated_completions".source =
         let
