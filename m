From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/redlib: add cfg.settings
Date: Tue, 01 Oct 2024 14:47:06 +0000
Message-ID: <345715.patch.672d7efbd5ce@nixpkgs.nixlore.dev>
In-Reply-To: <345715@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715/commits/672d7efbd5ce0ab864d570b4f737d075850d4843
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redlib.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
index 9c23e556584f..efdea9128aba 100644
--- a/nixos/modules/services/misc/redlib.nix
+++ b/nixos/modules/services/misc/redlib.nix
@@ -8,6 +8,8 @@
 let
   inherit (lib)
     concatStringsSep
+    isBool
+    mapAttrs
     mkEnableOption
     mkIf
     mkOption
@@ -22,6 +24,8 @@ let
     "--port ${toString cfg.port}"
     "--address ${cfg.address}"
   ]);
+
+  boolToString' = b: if b then "on" else "off";
 in
 {
   imports = [
@@ -63,6 +67,24 @@ in
         description = "Open ports in the firewall for the redlib web interface";
       };
 
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType =
+            with types;
+            attrsOf (
+              nullOr (oneOf [
+                bool
+                int
+                str
+              ])
+            );
+          options = { };
+        };
+        default = { };
+        description = ''
+          See [GitHub](https://github.com/redlib-org/redlib/tree/main?tab=readme-ov-file#configuration) for available settings.
+        '';
+      };
     };
   };
 
@@ -71,6 +93,7 @@ in
       description = "Private front-end for Reddit";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      environment = mapAttrs (_: v: if isBool v then boolToString' v else toString v) cfg.settings;
       serviceConfig = {
         DynamicUser = true;
         ExecStart = "${lib.getExe cfg.package} ${args}";
