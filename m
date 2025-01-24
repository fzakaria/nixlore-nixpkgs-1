From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/hylafax: use `concatLines`
Date: Fri, 24 Jan 2025 15:20:19 +0000
Message-ID: <376418.patch.6e51b48777e7@nixpkgs.nixlore.dev>
In-Reply-To: <376418@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418/commits/6e51b48777e7b57e1058eb4c99539f3ec85c1a9e
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...instead of `concatStringsSep "\n"`
---
 nixos/modules/services/networking/hylafax/systemd.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
index e8cb405dc638..abc2a53668d1 100644
--- a/nixos/modules/services/networking/hylafax/systemd.nix
+++ b/nixos/modules/services/networking/hylafax/systemd.nix
@@ -8,6 +8,7 @@
 let
 
   inherit (lib)
+    concatLines
     concatStringsSep
     mkIf
     mkMerge
@@ -29,7 +30,7 @@ let
       include = mkLines { Include = conf.Include or [ ]; };
       other = mkLines (conf // { Include = [ ]; });
     in
-    pkgs.writeText "hylafax-config${name}" (concatStringsSep "\n" (include ++ other));
+    pkgs.writeText "hylafax-config${name}" (concatLines (include ++ other));
 
   globalConfigPath = mkConfigFile "" cfg.faxqConfig;
 
@@ -51,7 +52,7 @@ let
     in
     pkgs.runCommand "hylafax-config-modems" {
       preferLocalBuild = true;
-    } ''mkdir --parents "$out/" ${concatStringsSep "\n" (mapModems mkLine)}'';
+    } ''mkdir --parents "$out/" ${concatLines (mapModems mkLine)}'';
 
   setupSpoolScript = pkgs.replaceVarsWith {
     name = "hylafax-setup-spool.sh";
