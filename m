From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/ncdns: Replace custom config format handling with `pkgs.formats.toml`
Date: Sun, 26 May 2024 20:00:36 +0000
Message-ID: <314933.patch.adaee656c26f@nixpkgs.nixlore.dev>
In-Reply-To: <314933@nixpkgs.nixlore.dev>
References: <314933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314933/commits/adaee656c26fcfb6c84f0d9b742b102851b4aa5f
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ncdns.nix | 22 +++------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/ncdns.nix b/nixos/modules/services/networking/ncdns.nix
index 115726381eb7..6de8248bbee8 100644
--- a/nixos/modules/services/networking/ncdns.nix
+++ b/nixos/modules/services/networking/ncdns.nix
@@ -6,23 +6,7 @@ let
   dataDir  = "/var/lib/ncdns";
   username = "ncdns";
 
-  valueType = with lib.types; oneOf [ int str bool path ]
-    // { description = "setting type (integer, string, bool or path)"; };
-
-  configType = with lib.types; attrsOf (nullOr (either valueType configType))
-    // { description = ''
-          ncdns.conf configuration type. The format consists of an
-          attribute set of settings. Each setting can be either `null`,
-          a value or an attribute set. The allowed values are integers,
-          strings, booleans or paths.
-         '';
-       };
-
-  configFile = pkgs.runCommand "ncdns.conf"
-    { json = builtins.toJSON cfg.settings;
-      passAsFile = [ "json" ];
-    }
-    "${pkgs.remarshal}/bin/json2toml < $jsonPath > $out";
+  format = pkgs.formats.toml {};
 
   defaultFiles = {
     public  = "${dataDir}/bit.key";
@@ -160,7 +144,7 @@ in
       };
 
       settings = lib.mkOption {
-        type = configType;
+        type = format.type;
         default = { };
         example = lib.literalExpression ''
           { # enable webserver
@@ -257,7 +241,7 @@ in
         User = "ncdns";
         StateDirectory = "ncdns";
         Restart = "on-failure";
-        ExecStart = "${pkgs.ncdns}/bin/ncdns -conf=${configFile}";
+        ExecStart = "${pkgs.ncdns}/bin/ncdns -conf=${format.generate "ncdns.conf" cfg.settings}";
       };
 
       preStart = lib.optionalString (cfg.dnssec.enable && needsKeygen) ''
