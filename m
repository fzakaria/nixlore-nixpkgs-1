From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] fix merge conflict
Date: Wed, 29 Jan 2025 19:59:14 +0000
Message-ID: <377801.patch.d6ca695cb0fc@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/d6ca695cb0fc4d4bf7e8b561c92b8dad5da22b88
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ncdns.nix | 36 +++------------------
 1 file changed, 4 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/networking/ncdns.nix b/nixos/modules/services/networking/ncdns.nix
index b1b721bb175b..72e72ce5a1f3 100644
--- a/nixos/modules/services/networking/ncdns.nix
+++ b/nixos/modules/services/networking/ncdns.nix
@@ -9,36 +9,8 @@ let
   cfg = cfgs.ncdns;
 
   dataDir = "/var/lib/ncdns";
-  username = "ncdns";
-
-  valueType =
-    with lib.types;
-    oneOf [
-      int
-      str
-      bool
-      path
-    ]
-    // {
-      description = "setting type (integer, string, bool or path)";
-    };
-
-  configType =
-    with lib.types;
-    attrsOf (nullOr (either valueType configType))
-    // {
-      description = ''
-        ncdns.conf configuration type. The format consists of an
-        attribute set of settings. Each setting can be either `null`,
-        a value or an attribute set. The allowed values are integers,
-        strings, booleans or paths.
-      '';
-    };
 
-  configFile = pkgs.runCommand "ncdns.conf" {
-    json = builtins.toJSON cfg.settings;
-    passAsFile = [ "json" ];
-  } "${pkgs.remarshal}/bin/json2toml < $jsonPath > $out";
+  format = pkgs.formats.toml { };
 
   defaultFiles = {
     public = "${dataDir}/bit.key";
@@ -52,7 +24,7 @@ let
     lib.flip lib.mapAttrsToList cfg.dnssec.keys (n: v: v == lib.getAttr n defaultFiles)
   );
 
-  mkDefaultAttrs = lib.mapAttrs (n: v: lib.mkDefault v);
+  mkDefaultAttrs = lib.mapAttrs (_n: v: lib.mkDefault v);
 
 in
 
@@ -177,7 +149,7 @@ in
       };
 
       settings = lib.mkOption {
-        type = configType;
+        type = format.type;
         default = { };
         example = lib.literalExpression ''
           { # enable webserver
@@ -280,7 +252,7 @@ in
         User = "ncdns";
         StateDirectory = "ncdns";
         Restart = "on-failure";
-        ExecStart = "${pkgs.ncdns}/bin/ncdns -conf=${configFile}";
+        ExecStart = "${pkgs.ncdns}/bin/ncdns -conf=${format.generate "ncdns.conf" cfg.settings}";
       };
 
       preStart = lib.optionalString (cfg.dnssec.enable && needsKeygen) ''
