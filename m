From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/opendkim: Add KeySize Support
Date: Wed, 12 Feb 2025 11:18:06 +0000
Message-ID: <381432.patch.25c0988a0ff4@nixpkgs.nixlore.dev>
In-Reply-To: <381432@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432/commits/25c0988a0ff4159ac889bca88cc4079cfee9ad69
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opendkim.nix | 42 +++++++++++-------------
 1 file changed, 20 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index a03ad080e8db..0ea2b622aef7 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -12,22 +12,15 @@ let
   trustedHostsFile = pkgs.writeText "TrustedHosts" (lib.concatStringsSep "\n" cfg.trustedHosts);
 
   mergedSettings =
-    if cfg.domainConfigs != { } then
-      (lib.optionalAttrs (cfg.trustedHosts != [ ]) {
-        InternalHosts = "refile:/etc/opendkim/TrustedHosts";
-        ExternalIgnoreList = "refile:/etc/opendkim/TrustedHosts";
-      })
-      // cfg.settings
-      // {
-        KeyTable = "refile:${cfg.keyPath}/KeyTable";
-        SigningTable = "refile:${cfg.keyPath}/SigningTable";
-      }
-    else
-      (lib.optionalAttrs (cfg.trustedHosts != [ ]) {
-        InternalHosts = "refile:/etc/opendkim/TrustedHosts";
-        ExternalIgnoreList = "refile:/etc/opendkim/TrustedHosts";
-      })
-      // cfg.settings;
+    (lib.optionalAttrs (cfg.trustedHosts != [ ]) {
+      InternalHosts = "refile:/etc/opendkim/TrustedHosts";
+      ExternalIgnoreList = "refile:/etc/opendkim/TrustedHosts";
+    })
+    // cfg.settings
+    // lib.optionalAttrs (cfg.domainConfigs != { }) {
+      KeyTable = "refile:${cfg.keyPath}/KeyTable";
+      SigningTable = "refile:${cfg.keyPath}/SigningTable";
+    };
 
   configFile = pkgs.writeText "opendkim.conf" (
     lib.concatStringsSep "\n" (lib.mapAttrsToList (name: value: "${name} ${value}") mergedSettings)
@@ -159,6 +152,15 @@ in
           These hosts will be added to TrustedHosts file used by InternalHosts and ExternalIgnoreList.
         '';
       };
+
+      keySize = lib.mkOption {
+        type = lib.types.int;
+        default = 2048;
+        description = ''
+          Key size in bits for RSA key generation.
+          Common values are 1024, 2048, or 4096.
+        '';
+      };
     };
   };
 
@@ -205,11 +207,9 @@ in
               lib.mapAttrsToList (domain: conf: ''
                 mkdir -p "${cfg.keyPath}/${domain}"
                 if ! test -f ${domain}/${conf.selector}.private; then
-                  ${pkgs.opendkim}/bin/opendkim-genkey -s ${conf.selector} -d ${domain} -D "${cfg.keyPath}/${domain}"
+                  ${pkgs.opendkim}/bin/opendkim-genkey -b ${toString cfg.keySize} -s ${conf.selector} -d ${domain} -D "${cfg.keyPath}/${domain}"
                   echo "Generated OpenDKIM key for ${domain}! Please update your DNS settings:\n"
-                  echo "-------------------------------------------------------------"
                   cat ${domain}/${conf.selector}.txt
-                  echo "-------------------------------------------------------------"
                 fi
               '') cfg.domainConfigs
             )}
@@ -235,11 +235,9 @@ in
           ''
             cd "${cfg.keyPath}"
             if ! test -f ${cfg.selector}.private; then
-              ${pkgs.opendkim}/bin/opendkim-genkey -s ${cfg.selector} -d all-domains-generic-key
+              ${pkgs.opendkim}/bin/opendkim-genkey -b ${toString cfg.keySize} -s ${cfg.selector} -d all-domains-generic-key
               echo "Generated OpenDKIM key! Please update your DNS settings:\n"
-              echo "-------------------------------------------------------------"
               cat ${cfg.selector}.txt
-              echo "-------------------------------------------------------------"
             fi
           '';
 
