From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/opendkim: add package support
Date: Wed, 12 Feb 2025 11:18:09 +0000
Message-ID: <381432.patch.535a16eb865f@nixpkgs.nixlore.dev>
In-Reply-To: <381432@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432/commits/535a16eb865f059b98b99553a9db4ff3888f1848
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opendkim.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index 5e49dcd8f32c..d95a3a05bc84 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -62,6 +62,8 @@ in
     services.opendkim = {
       enable = lib.mkEnableOption "OpenDKIM sender authentication system";
 
+      package = lib.mkPackageOption pkgs "opendkim" { };
+
       socket = lib.mkOption {
         type = lib.types.str;
         default = defaultSock;
@@ -192,10 +194,12 @@ in
           "opendkim/TrustedHosts".source = trustedHostsFile;
         })
       ];
-      systemPackages = [ pkgs.opendkim ];
+      systemPackages = [ cfg.package ];
     };
 
-    services.opendkim.configFile = lib.mkIf (cfg.settings != { }) configFile;
+    services.opendkim.configFile = lib.mkIf (
+      cfg.settings != { } && cfg.domainConfigs == { }
+    ) configFile;
 
     systemd.tmpfiles.rules = [
       "d '${cfg.keyPath}' - ${cfg.user} ${cfg.group} - -"
@@ -214,7 +218,7 @@ in
               lib.mapAttrsToList (domain: conf: ''
                 mkdir -p "${cfg.keyPath}/${domain}"
                 if ! test -f ${domain}/${conf.selector}.private; then
-                  ${pkgs.opendkim}/bin/opendkim-genkey -b ${toString cfg.keySize} -s ${conf.selector} -d ${domain} -D "${cfg.keyPath}/${domain}"
+                  ${lib.getExe' cfg.package "opendkim-genkey"} -b ${toString cfg.keySize} -s ${conf.selector} -d ${domain} -D "${cfg.keyPath}/${domain}"
                   echo "Generated OpenDKIM key for ${domain}! Please update your DNS settings:\n"
                   cat ${domain}/${conf.selector}.txt
                 fi
@@ -242,14 +246,14 @@ in
           ''
             cd "${cfg.keyPath}"
             if ! test -f ${cfg.selector}.private; then
-              ${pkgs.opendkim}/bin/opendkim-genkey -b ${toString cfg.keySize} -s ${cfg.selector} -d all-domains-generic-key
+              ${lib.getExe' cfg.package "opendkim-genkey"} -b ${toString cfg.keySize} -s ${cfg.selector} -d all-domains-generic-key
               echo "Generated OpenDKIM key! Please update your DNS settings:\n"
               cat ${cfg.selector}.txt
             fi
           '';
 
       serviceConfig = {
-        ExecStart = "${pkgs.opendkim}/bin/opendkim ${lib.escapeShellArgs args}";
+        ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs args}";
         User = cfg.user;
         Group = cfg.group;
         RuntimeDirectory = lib.optional (cfg.socket == defaultSock) "opendkim";
