From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/emacs: add alternateEditor option
Date: Fri, 31 May 2024 19:14:17 +0000
Message-ID: <316230.patch.9a50ec15c5b6@nixpkgs.nixlore.dev>
In-Reply-To: <316230@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230/commits/9a50ec15c5b6efad8c85b37102f5f727d1e607b0
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/emacs.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 35f257cee1e3..064e45507a59 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -9,9 +9,9 @@ let
   editorScript = pkgs.writeScriptBin "emacseditor" ''
     #!${pkgs.runtimeShell}
     if [ -z "$1" ]; then
-      exec ${cfg.package}/bin/emacsclient --create-frame --alternate-editor ${cfg.package}/bin/emacs
+      exec ${cfg.package}/bin/emacsclient --create-frame
     else
-      exec ${cfg.package}/bin/emacsclient --alternate-editor ${cfg.package}/bin/emacs "$@"
+      exec ${cfg.package}/bin/emacsclient "$@"
     fi
   '';
 
@@ -55,6 +55,20 @@ in
       '';
     };
 
+    alternateEditor = mkOption {
+      type = types.str;
+      default = "emacs";
+      example = "vi";
+      description = ''
+        If the Emacs server is not running, the shell command in this
+        environment variable runs instead. If set to the empty string, Emacs
+        starts in daemon mode, and the client tries to connect to it. Will be
+        overridden by the `--alternate-editor` option, if present.
+
+        Here it defaults to a non-daemon instance of Emacs.
+      '';
+    };
+
     startWithGraphical = mkOption {
       type = types.bool;
       default = config.services.xserver.enable;
@@ -85,7 +99,10 @@ in
 
     environment.systemPackages = [ cfg.package editorScript ];
 
-    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacseditor");
+    environment.variables = {
+      EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacseditor");
+      ALTERNATE_EDITOR = cfg.alternateEditor;
+    };
   };
 
   meta.doc = ./emacs.md;
