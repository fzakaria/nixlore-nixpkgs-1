From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamemode: add start and end option to define their composition
Date: Wed, 02 Oct 2024 12:01:20 +0000
Message-ID: <345916.patch.8cd1f070ca45@nixpkgs.nixlore.dev>
In-Reply-To: <345916@nixpkgs.nixlore.dev>
References: <345916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345916/commits/8cd1f070ca45eb88fae6f2499d7adcac13ea5608
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These options "exist" already in the form of the RFC42 `settings` option but, as
INI values, they do not compose. Upstream uses a quirky variant of the INI
format where multi-line values are allowed[1] which is intended to be used for
these two settings.

This is an alternative to https://github.com/NixOS/nixpkgs/pull/345121 which
does not weaken the `settings` type's checking and instead uses abstraction with
clear rules to make them compose instead.

Fixes https://github.com/NixOS/nixpkgs/issues/343575

[1]https://github.com/FeralInteractive/gamemode/blob/c54d6d4243b0dd0afcb49f2c9836d432da171a2b/example/gamemode.ini#L105-L111
---
 nixos/modules/programs/gamemode.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
index 14892f9c6eac..8a8bde74d7a2 100644
--- a/nixos/modules/programs/gamemode.nix
+++ b/nixos/modules/programs/gamemode.nix
@@ -14,6 +14,44 @@ in
         default = true;
       };
 
+      start = lib.mkOption {
+        type = with lib.types; attrsOf str;
+        description = ''
+          Bash scripts to run when gamemode starts.
+
+          Ordering depends on alphabetical order of the script names.
+        '';
+        example = {
+          myScript = ''
+            echo "Gamemode has started!"
+            echo "You can run arbitrary commands here"
+          '';
+          myZZZScript = ''
+            echo "This runs after myScript"
+          '';
+        };
+        default = { };
+      };
+
+      end = lib.mkOption {
+        type = with lib.types; attrsOf str;
+        description = ''
+          Bash scripts to run when gamemode ends.
+
+          Ordering depends on alphabetical order of the script names.
+        '';
+        example = {
+          myScript = ''
+            echo "Gamemode has ended!"
+            echo "You can run arbitrary commands here"
+          '';
+          myZZZScript = ''
+            echo "This runs after myScript"
+          '';
+        };
+        default = { };
+      };
+
       settings = lib.mkOption {
         type = settingsFormat.type;
         default = { };
@@ -90,6 +128,25 @@ in
     };
 
     users.groups.gamemode = { };
+
+    programs.gamemode.settings =
+      let
+        mkStartStopCommand =
+          scripts: type:
+          lib.pipe scripts [
+            (lib.mapAttrsToList pkgs.writeShellScript)
+            lib.concatLines
+            (pkgs.writeShellScript "gamemode-${type}.sh")
+            toString
+            (lib.mkIf (scripts != { }))
+          ];
+      in
+      {
+        custom = {
+          start = mkStartStopCommand cfg.start "start";
+          end = mkStartStopCommand cfg.end "end";
+        };
+      };
   };
 
   meta = {
