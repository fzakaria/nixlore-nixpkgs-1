From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soju: add envsubst support for loading secrets at runtime
Date: Sat, 13 Jan 2024 14:03:49 +0000
Message-ID: <280739.patch.fd9f617d31a9@nixpkgs.nixlore.dev>
In-Reply-To: <280739@nixpkgs.nixlore.dev>
References: <280739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280739/commits/fd9f617d31a99de433badc2d15ffb80c223e908d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/soju.nix | 24 +++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index 7f0ac3e3b8e6..0960a15332ca 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -11,7 +11,8 @@ let
   logCfg = optionalString cfg.enableMessageLogging
     "log fs ${stateDir}/logs";
 
-  configFile = pkgs.writeText "soju.conf" ''
+  configFile = "/etc/soju.conf";
+  configFileUnsubstituted = pkgs.writeText "soju.conf" ''
     ${listenCfg}
     hostname ${cfg.hostName}
     ${tlsCfg}
@@ -60,6 +61,14 @@ in
       description = lib.mdDoc "Path to server TLS certificate key.";
     };
 
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = lib.mdDoc ''
+        File containing environment variables to be substituted into the final configuration.
+      '';
+    };
+
     enableMessageLogging = mkOption {
       type = types.bool;
       default = true;
@@ -113,8 +122,21 @@ in
       after = [ "network-online.target" ];
       serviceConfig = {
         DynamicUser = true;
+        EnvironmentFile = cfg.environmentFile;
         Restart = "always";
         ExecStart = "${pkgs.soju}/bin/soju -config ${configFile}";
+        ExecStartPre = "+${pkgs.writeShellScript "soju-envsubst" ''
+          # substitute the settings file by environment variables
+          # in this case read from EnvironmentFile
+          test -f '${configFile}' && rm -f '${configFile}'
+          old_umask=$(umask)
+          umask 0177
+          ${pkgs.envsubst}/bin/envsubst \
+            -o '${configFile}' \
+            -i '${configFileUnsubstituted}'
+          umask $old_umask
+          chown soju ${configFile}
+        ''}";
         StateDirectory = "soju";
       };
     };
