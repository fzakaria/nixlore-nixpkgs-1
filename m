From: "Anthony Rodriguez" <anthony@nezia.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/documentation: add nixpkgs-help
Date: Sun, 20 Apr 2025 20:13:04 +0000
Message-ID: <400381.patch.5116dffccb98@nixpkgs.nixlore.dev>
In-Reply-To: <400381@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381/commits/5116dffccb98f77f01891a5f1ddc453ec38a7394
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an option to enable a local version of the nixpkgs manual, akin to
what's already done with the NixOS manual (`nixpkgs-help` with a desktop
entry for easy access).
---
 nixos/modules/misc/documentation.nix | 56 ++++++++++++++++++++++++----
 1 file changed, 49 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index 7545bbd4d7db..8720f1b97398 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -11,7 +11,6 @@
   specialArgs,
   ...
 }:
-
 let
   inherit (lib)
     cleanSourceFilter
@@ -188,7 +187,6 @@ let
         exec = "nixos-help";
         categories = [ "System" ];
       };
-
     in
     pkgs.symlinkJoin {
       name = "nixos-help";
@@ -198,8 +196,43 @@ let
       ];
     };
 
-in
+  nixpkgs-help =
+    let
+      helpScript = pkgs.writeShellScriptBin "nixpkgs-help" ''
+        # Finds first executable browser in a colon-separated list.
+        # (see how xdg-open defines BROWSER)
+        browser="$(
+          IFS=: ; for b in $BROWSER; do
+            [ -n "$(type -P "$b" || true)" ] && echo "$b" && break
+          done
+        )"
+        if [ -z "$browser" ]; then
+          browser="$(type -P xdg-open || true)"
+          if [ -z "$browser" ]; then
+            browser="${pkgs.w3m-nographics}/bin/w3m"
+          fi
+        fi
+        exec "$browser" ${pkgs.nixpkgs-manual}/share/doc/nixpkgs/index.html
+      '';
 
+      desktopItem = pkgs.makeDesktopItem {
+        name = "nixpkgs-manual";
+        desktopName = "Nixpkgs Manual";
+        genericName = "System Manual";
+        comment = "View Nixpkgs documentation in a web browser";
+        icon = "nix-snowflake";
+        exec = "nixpkgs-help";
+        categories = [ "System" ];
+      };
+    in
+    pkgs.symlinkJoin {
+      name = "nixpkgs-help";
+      paths = [
+        helpScript
+        desktopItem
+      ];
+    };
+in
 {
   imports = [
     ./man-db.nix
@@ -220,9 +253,7 @@ in
   ];
 
   options = {
-
     documentation = {
-
       enable = mkOption {
         type = types.bool;
         default = true;
@@ -362,8 +393,17 @@ in
         '';
       };
 
-    };
+      nixpkgs.enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to install Nixpkgs' own documentation.
 
+          - This includes the HTML manual and the {command}`nixpkgs-help` command if
+            {option}`documentation.doc.enable` is set.
+        '';
+      };
+    };
   };
 
   config = mkIf cfg.enable (mkMerge [
@@ -422,6 +462,8 @@ in
         ];
     })
 
+    (mkIf cfg.nixpkgs.enable {
+      environment.systemPackages = optional cfg.doc.enable nixpkgs-help;
+    })
   ]);
-
 }
