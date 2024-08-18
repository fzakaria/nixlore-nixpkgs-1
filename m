From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] nixos/wordlist: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:18 +0000
Message-ID: <335631.patch.30c85fe74df7@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/30c85fe74df77e80cbe72076502d91ab14f3207e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/wordlist.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
index 988b522d7431..67c83ff2baaa 100644
--- a/nixos/modules/misc/wordlist.nix
+++ b/nixos/modules/misc/wordlist.nix
@@ -1,5 +1,4 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   concatAndSort = name: files: pkgs.runCommand name {} ''
     awk 1 ${lib.escapeShellArgs files} | sed '{ /^\s*$/d; s/^\s\+//; s/\s\+$// }' | sort | uniq > $out
@@ -8,16 +7,16 @@ in
 {
   options = {
     environment.wordlist = {
-      enable = mkEnableOption "environment variables for lists of words";
+      enable = lib.mkEnableOption "environment variables for lists of words";
 
-      lists = mkOption {
-        type = types.attrsOf (types.nonEmptyListOf types.path);
+      lists = lib.mkOption {
+        type = lib.types.attrsOf (lib.types.nonEmptyListOf lib.types.path);
 
         default = {
           WORDLIST = [ "${pkgs.scowl}/share/dict/words.txt" ];
         };
 
-        defaultText = literalExpression ''
+        defaultText = lib.literalExpression ''
           {
             WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
           }
@@ -34,7 +33,7 @@ in
           task.
         '';
 
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
             AUGMENTED_WORDLIST = [
@@ -50,7 +49,7 @@ in
     };
   };
 
-  config = mkIf config.environment.wordlist.enable {
+  config = lib.mkIf config.environment.wordlist.enable {
     environment.variables =
       lib.mapAttrs
         (name: value: "${concatAndSort "wordlist-${name}" value}")
