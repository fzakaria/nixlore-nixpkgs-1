From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pcscd: add package option
Date: Sun, 08 Sep 2024 18:25:22 +0000
Message-ID: <340570.patch.3f1e3a2a86f7@nixpkgs.nixlore.dev>
In-Reply-To: <340570@nixpkgs.nixlore.dev>
References: <340570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340570/commits/3f1e3a2a86f7892e1560c9c8262ece7d470cb7ab
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/pcscd.nix | 25 +++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 2fdc115a07ed..33dcc272549b 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -7,14 +7,12 @@
 let
   cfg = config.services.pcscd;
   cfgFile = pkgs.writeText "reader.conf" (
-    builtins.concatStringsSep "\n\n" config.services.pcscd.readerConfigs
+    builtins.concatStringsSep "\n\n" cfg.readerConfigs
   );
 
-  package = if config.security.polkit.enable then pkgs.pcscliteWithPolkit else pkgs.pcsclite;
-
   pluginEnv = pkgs.buildEnv {
     name = "pcscd-plugins";
-    paths = map (p: "${p}/pcsc/drivers") config.services.pcscd.plugins;
+    paths = map (p: "${p}/pcsc/drivers") cfg.plugins;
   };
 
 in
@@ -36,6 +34,17 @@ in
   options.services.pcscd = {
     enable = lib.mkEnableOption "PCSC-Lite daemon, to access smart cards using SCard API (PC/SC)";
 
+    package = lib.mkOption {
+      type = lib.types.package;
+      description = "The pcsclite package to use.";
+      default = if config.security.polkit.enable then pkgs.pcscliteWithPolkit else pkgs.pcsclite;
+      defaultText = lib.literalExpression ''
+        if config.security.polkit.enable
+        then "pkgs.pcscliteWithPolkit"
+        else "pkgs.pcsclite"
+      '';
+    };
+
     plugins = lib.mkOption {
       type = lib.types.listOf lib.types.package;
       defaultText = lib.literalExpression "[ pkgs.ccid ]";
@@ -68,11 +77,11 @@ in
     };
   };
 
-  config = lib.mkIf config.services.pcscd.enable {
+  config = lib.mkIf cfg.enable {
     environment.etc."reader.conf".source = cfgFile;
 
-    environment.systemPackages = [ package ];
-    systemd.packages = [ package ];
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
 
     services.pcscd.plugins = [ pkgs.ccid ];
 
@@ -91,7 +100,7 @@ in
       # https://github.com/NixOS/nixpkgs/issues/121088
       serviceConfig.ExecStart = [
         ""
-        "${lib.getExe package} -f -x -c ${cfgFile} ${lib.escapeShellArgs cfg.extraArgs}"
+        "${lib.getExe cfg.package} -f -x -c ${cfgFile} ${lib.escapeShellArgs cfg.extraArgs}"
       ];
     };
   };
