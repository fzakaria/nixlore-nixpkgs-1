From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/opendkim: Add TrustedHosts support
Date: Wed, 12 Feb 2025 11:18:05 +0000
Message-ID: <381432.patch.74e6c65a77a0@nixpkgs.nixlore.dev>
In-Reply-To: <381432@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432/commits/74e6c65a77a0b269bb9cb627ca62ff656a6d300d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opendkim.nix | 40 +++++++++++++++++++++---
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index 444f323d98fd..a03ad080e8db 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -9,16 +9,25 @@ let
   cfg = config.services.opendkim;
 
   defaultSock = "local:/run/opendkim/opendkim.sock";
+  trustedHostsFile = pkgs.writeText "TrustedHosts" (lib.concatStringsSep "\n" cfg.trustedHosts);
 
   mergedSettings =
     if cfg.domainConfigs != { } then
-      cfg.settings
+      (lib.optionalAttrs (cfg.trustedHosts != [ ]) {
+        InternalHosts = "refile:/etc/opendkim/TrustedHosts";
+        ExternalIgnoreList = "refile:/etc/opendkim/TrustedHosts";
+      })
+      // cfg.settings
       // {
         KeyTable = "refile:${cfg.keyPath}/KeyTable";
         SigningTable = "refile:${cfg.keyPath}/SigningTable";
       }
     else
-      cfg.settings;
+      (lib.optionalAttrs (cfg.trustedHosts != [ ]) {
+        InternalHosts = "refile:/etc/opendkim/TrustedHosts";
+        ExternalIgnoreList = "refile:/etc/opendkim/TrustedHosts";
+      })
+      // cfg.settings;
 
   configFile = pkgs.writeText "opendkim.conf" (
     lib.concatStringsSep "\n" (lib.mapAttrsToList (name: value: "${name} ${value}") mergedSettings)
@@ -134,6 +143,22 @@ in
         default = { };
         description = "Optional per-domain configurations for selectors";
       };
+
+      trustedHosts = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ ];
+        example = [
+          "127.0.0.1"
+          "::1"
+          "localhost"
+          "192.168.1.0/24"
+          "*.example.com"
+        ];
+        description = ''
+          List of hosts that are considered trusted and allowed to send emails.
+          These hosts will be added to TrustedHosts file used by InternalHosts and ExternalIgnoreList.
+        '';
+      };
     };
   };
 
@@ -150,9 +175,14 @@ in
     };
 
     environment = {
-      etc = lib.mkIf (mergedSettings != { }) {
-        "opendkim/opendkim.conf".source = configFile;
-      };
+      etc = lib.mkMerge [
+        (lib.mkIf (mergedSettings != { }) {
+          "opendkim/opendkim.conf".source = configFile;
+        })
+        (lib.mkIf (cfg.trustedHosts != [ ]) {
+          "opendkim/TrustedHosts".source = trustedHostsFile;
+        })
+      ];
       systemPackages = [ pkgs.opendkim ];
     };
 
