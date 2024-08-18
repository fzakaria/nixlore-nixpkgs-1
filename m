From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] nixos/vte: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:34 +0000
Message-ID: <335603.patch.e50a74b6f9d8@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/e50a74b6f9d8e13404ca0abd0ea5b14a0c894da2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/vte.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/config/vte.nix b/nixos/modules/config/vte.nix
index e0b48c3fb4a8..a86a148b54f9 100644
--- a/nixos/modules/config/vte.nix
+++ b/nixos/modules/config/vte.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
 
   vteInitSnippet = ''
@@ -15,14 +12,14 @@ in
 {
 
   meta = {
-    maintainers = teams.gnome.members;
+    maintainers = lib.teams.gnome.members;
   };
 
   options = {
 
-    programs.bash.vteIntegration = mkOption {
+    programs.bash.vteIntegration = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Whether to enable Bash integration for VTE terminals.
         This allows it to preserve the current directory of the shell
@@ -30,9 +27,9 @@ in
       '';
     };
 
-    programs.zsh.vteIntegration = mkOption {
+    programs.zsh.vteIntegration = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Whether to enable Zsh integration for VTE terminals.
         This allows it to preserve the current directory of the shell
@@ -42,12 +39,12 @@ in
 
   };
 
-  config = mkMerge [
-    (mkIf config.programs.bash.vteIntegration {
-      programs.bash.interactiveShellInit = mkBefore vteInitSnippet;
+  config = lib.mkMerge [
+    (lib.mkIf config.programs.bash.vteIntegration {
+      programs.bash.interactiveShellInit = lib.mkBefore vteInitSnippet;
     })
 
-    (mkIf config.programs.zsh.vteIntegration {
+    (lib.mkIf config.programs.zsh.vteIntegration {
       programs.zsh.interactiveShellInit = vteInitSnippet;
     })
   ];
