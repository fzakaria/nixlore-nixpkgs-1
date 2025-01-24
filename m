From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/hylafax: unify `lib` imports
Date: Fri, 24 Jan 2025 15:20:17 +0000
Message-ID: <376418.patch.8378491df3d5@nixpkgs.nixlore.dev>
In-Reply-To: <376418@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418/commits/8378491df3d5e6c1187d738130ef70ae2ba8a50b
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/hylafax/options.nix  | 12 +++++++++---
 .../modules/services/networking/hylafax/systemd.nix  |  8 ++++++--
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
index d03c28c9019d..237dbe30f319 100644
--- a/nixos/modules/services/networking/hylafax/options.nix
+++ b/nixos/modules/services/networking/hylafax/options.nix
@@ -7,20 +7,26 @@
 
 let
 
-  inherit (lib.options) literalExpression mkEnableOption mkOption;
+  inherit (lib)
+    literalExpression
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    ;
   inherit (lib.types)
+    attrsOf
     bool
     enum
     ints
     lines
-    attrsOf
     nonEmptyStr
     nullOr
     path
     str
     submodule
     ;
-  inherit (lib.modules) mkDefault mkIf mkMerge;
 
   commonDescr = ''
     Values can be either strings or integers
diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
index 1405cbc3e826..e8cb405dc638 100644
--- a/nixos/modules/services/networking/hylafax/systemd.nix
+++ b/nixos/modules/services/networking/hylafax/systemd.nix
@@ -7,8 +7,12 @@
 
 let
 
-  inherit (lib) mkIf mkMerge;
-  inherit (lib) concatStringsSep optionalString;
+  inherit (lib)
+    concatStringsSep
+    mkIf
+    mkMerge
+    optionalString
+    ;
 
   cfg = config.services.hylafax;
   mapModems = lib.forEach (lib.attrValues cfg.modems);
