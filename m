From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.sympa: remove `with lib;`
Date: Tue, 27 Aug 2024 18:13:19 +0000
Message-ID: <337757.patch.fa20162c7990@nixpkgs.nixlore.dev>
In-Reply-To: <337757@nixpkgs.nixlore.dev>
References: <337757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337757/commits/fa20162c7990287a61d2a7e7f826b251084b0ded
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/sympa.nix | 147 +++++++++++++-------------
 1 file changed, 72 insertions(+), 75 deletions(-)

diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index fa8d3b82aaa0..c83844516557 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -1,14 +1,11 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.sympa;
   dataDir = "/var/lib/sympa";
   user = "sympa";
   group = "sympa";
   pkg = pkgs.sympa;
-  fqdns = attrNames cfg.domains;
+  fqdns = lib.attrNames cfg.domains;
   usingNginx = cfg.web.enable && cfg.web.server == "nginx";
   mysqlLocal = cfg.database.createLocally && cfg.database.type == "MySQL";
   pgsqlLocal = cfg.database.createLocally && cfg.database.type == "PostgreSQL";
@@ -42,15 +39,15 @@ let
   } // commonServiceConfig;
 
   configVal = value:
-    if isBool value then
+    if lib.isBool value then
       if value then "on" else "off"
     else toString value;
-  configGenerator = c: concatStrings (flip mapAttrsToList c (key: val: "${key}\t${configVal val}\n"));
+  configGenerator = c: lib.concatStrings (lib.flip lib.mapAttrsToList c (key: val: "${key}\t${configVal val}\n"));
 
   mainConfig = pkgs.writeText "sympa.conf" (configGenerator cfg.settings);
   robotConfig = fqdn: domain: pkgs.writeText "${fqdn}-robot.conf" (configGenerator domain.settings);
 
-  transport = pkgs.writeText "transport.sympa" (concatStringsSep "\n" (flip map fqdns (domain: ''
+  transport = pkgs.writeText "transport.sympa" (lib.concatStringsSep "\n" (lib.flip map fqdns (domain: ''
     ${domain}                        error:User unknown in recipient table
     sympa@${domain}                  sympa:sympa@${domain}
     listmaster@${domain}             sympa:listmaster@${domain}
@@ -58,7 +55,7 @@ let
     abuse-feedback-report@${domain}  sympabounce:sympa@${domain}
   '')));
 
-  virtual = pkgs.writeText "virtual.sympa" (concatStringsSep "\n" (flip map fqdns (domain: ''
+  virtual = pkgs.writeText "virtual.sympa" (lib.concatStringsSep "\n" (lib.flip map fqdns (domain: ''
     sympa-request@${domain}  postmaster@localhost
     sympa-owner@${domain}    postmaster@localhost
   '')));
@@ -73,16 +70,16 @@ let
     [% list.name %][% return_path_suffix %]@[% list.domain %] sympabounce:[% list.name %]@[% list.domain %]
   '';
 
-  enabledFiles = filterAttrs (n: v: v.enable) cfg.settingsFile;
+  enabledFiles = lib.filterAttrs (n: v: v.enable) cfg.settingsFile;
 in
 {
 
   ###### interface
-  options.services.sympa = with types; {
+  options.services.sympa = with lib.types; {
 
-    enable = mkEnableOption "Sympa mailing list manager";
+    enable = lib.mkEnableOption "Sympa mailing list manager";
 
-    lang = mkOption {
+    lang = lib.mkOption {
       type = str;
       default = "en_US";
       example = "cs";
@@ -93,7 +90,7 @@ in
       '';
     };
 
-    listMasters = mkOption {
+    listMasters = lib.mkOption {
       type = listOf str;
       example = [ "postmaster@sympa.example.org" ];
       description = ''
@@ -102,7 +99,7 @@ in
       '';
     };
 
-    mainDomain = mkOption {
+    mainDomain = lib.mkOption {
       type = nullOr str;
       default = null;
       example = "lists.example.org";
@@ -112,10 +109,10 @@ in
       '';
     };
 
-    domains = mkOption {
+    domains = lib.mkOption {
       type = attrsOf (submodule ({ name, config, ... }: {
         options = {
-          webHost = mkOption {
+          webHost = lib.mkOption {
             type = nullOr str;
             default = null;
             example = "archive.example.org";
@@ -124,13 +121,13 @@ in
               DNS record of type A (or AAAA or CNAME) has to exist with this value.
             '';
           };
-          webLocation = mkOption {
+          webLocation = lib.mkOption {
             type = str;
             default = "/";
             example = "/sympa";
             description = "URL path part of the web interface.";
           };
-          settings = mkOption {
+          settings = lib.mkOption {
             type = attrsOf (oneOf [ str int bool ]);
             default = {};
             example = {
@@ -144,8 +141,8 @@ in
           };
         };
 
-        config.settings = mkIf (cfg.web.enable && config.webHost != null) {
-          wwsympa_url = mkDefault "https://${config.webHost}${strings.removeSuffix "/" config.webLocation}";
+        config.settings = lib.mkIf (cfg.web.enable && config.webHost != null) {
+          wwsympa_url = lib.mkDefault "https://${config.webHost}${lib.removeSuffix "/" config.webLocation}";
         };
       }));
 
@@ -153,7 +150,7 @@ in
         Email domains handled by this instance. There have
         to be MX records for keys of this attribute set.
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           "lists.example.org" = {
             webHost = "lists.example.org";
@@ -168,14 +165,14 @@ in
     };
 
     database = {
-      type = mkOption {
+      type = lib.mkOption {
         type = enum [ "SQLite" "PostgreSQL" "MySQL" ];
         default = "SQLite";
         example = "MySQL";
         description = "Database engine to use.";
       };
 
-      host = mkOption {
+      host = lib.mkOption {
         type = nullOr str;
         default = null;
         description = ''
@@ -191,29 +188,29 @@ in
         '';
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         type = nullOr port;
         default = null;
         description = "Database port. Use `null` for default port.";
       };
 
-      name = mkOption {
+      name = lib.mkOption {
         type = str;
         default = if cfg.database.type == "SQLite" then "${dataDir}/sympa.sqlite" else "sympa";
-        defaultText = literalExpression ''if database.type == "SQLite" then "${dataDir}/sympa.sqlite" else "sympa"'';
+        defaultText = lib.literalExpression ''if database.type == "SQLite" then "${dataDir}/sympa.sqlite" else "sympa"'';
         description = ''
           Database name. When using SQLite this must be an absolute
           path to the database file.
         '';
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         type = nullOr str;
         default = user;
         description = "Database user. The system user name is used as a default.";
       };
 
-      passwordFile = mkOption {
+      passwordFile = lib.mkOption {
         type = nullOr path;
         default = null;
         example = "/run/keys/sympa-dbpassword";
@@ -222,7 +219,7 @@ in
         '';
       };
 
-      createLocally = mkOption {
+      createLocally = lib.mkOption {
         type = bool;
         default = true;
         description = "Whether to create a local database automatically.";
@@ -230,13 +227,13 @@ in
     };
 
     web = {
-      enable = mkOption {
+      enable = lib.mkOption {
         type = bool;
         default = true;
         description = "Whether to enable Sympa web interface.";
       };
 
-      server = mkOption {
+      server = lib.mkOption {
         type = enum [ "nginx" "none" ];
         default = "nginx";
         description = ''
@@ -246,7 +243,7 @@ in
         '';
       };
 
-      https = mkOption {
+      https = lib.mkOption {
         type = bool;
         default = true;
         description = ''
@@ -255,7 +252,7 @@ in
         '';
       };
 
-      fcgiProcs = mkOption {
+      fcgiProcs = lib.mkOption {
         type = ints.positive;
         default = 2;
         description = "Number of FastCGI processes to fork.";
@@ -263,7 +260,7 @@ in
     };
 
     mta = {
-      type = mkOption {
+      type = lib.mkOption {
         type = enum [ "postfix" "none" ];
         default = "postfix";
         description = ''
@@ -276,10 +273,10 @@ in
       };
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type = attrsOf (oneOf [ str int bool ]);
       default = {};
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           default_home = "lists";
           viewlogs_page_size = 50;
@@ -292,29 +289,29 @@ in
       '';
     };
 
-    settingsFile = mkOption {
+    settingsFile = lib.mkOption {
       type = attrsOf (submodule ({ name, config, ... }: {
         options = {
-          enable = mkOption {
+          enable = lib.mkOption {
             type = bool;
             default = true;
             description = "Whether this file should be generated. This option allows specific files to be disabled.";
           };
-          text = mkOption {
+          text = lib.mkOption {
             default = null;
             type = nullOr lines;
             description = "Text of the file.";
           };
-          source = mkOption {
+          source = lib.mkOption {
             type = path;
             description = "Path of the source file.";
           };
         };
 
-        config.source = mkIf (config.text != null) (mkDefault (pkgs.writeText "sympa-${baseNameOf name}" config.text));
+        config.source = lib.mkIf (config.text != null) (lib.mkDefault (pkgs.writeText "sympa-${baseNameOf name}" config.text));
       }));
       default = {};
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           "list_data/lists.example.org/help" = {
             text = "subject This list provides help to users";
@@ -327,11 +324,11 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
-    services.sympa.settings = (mapAttrs (_: v: mkDefault v) {
-      domain     = if cfg.mainDomain != null then cfg.mainDomain else head fqdns;
-      listmaster = concatStringsSep "," cfg.listMasters;
+    services.sympa.settings = (lib.mapAttrs (_: v: lib.mkDefault v) {
+      domain     = if cfg.mainDomain != null then cfg.mainDomain else lib.head fqdns;
+      listmaster = lib.concatStringsSep "," cfg.listMasters;
       lang       = cfg.lang;
 
       home        = "${dataDir}/list_data";
@@ -344,24 +341,24 @@ in
       db_name = cfg.database.name;
       db_user = cfg.database.name;
     }
-    // (optionalAttrs (cfg.database.host != null) {
+    // (lib.optionalAttrs (cfg.database.host != null) {
       db_host = cfg.database.host;
     })
-    // (optionalAttrs mysqlLocal {
+    // (lib.optionalAttrs mysqlLocal {
       db_host = "localhost"; # use unix domain socket
     })
-    // (optionalAttrs pgsqlLocal {
+    // (lib.optionalAttrs pgsqlLocal {
       db_host = "/run/postgresql"; # use unix domain socket
     })
-    // (optionalAttrs (cfg.database.port != null) {
+    // (lib.optionalAttrs (cfg.database.port != null) {
       db_port = cfg.database.port;
     })
-    // (optionalAttrs (cfg.mta.type == "postfix") {
+    // (lib.optionalAttrs (cfg.mta.type == "postfix") {
       sendmail_aliases = "${dataDir}/sympa_transport";
       aliases_program  = "${pkgs.postfix}/bin/postmap";
       aliases_db_type  = "hash";
     })
-    // (optionalAttrs cfg.web.enable {
+    // (lib.optionalAttrs cfg.web.enable {
       static_content_path = "${dataDir}/static_content";
       css_path            = "${dataDir}/static_content/css";
       pictures_path       = "${dataDir}/static_content/pictures";
@@ -369,12 +366,12 @@ in
     }));
 
     services.sympa.settingsFile = {
-      "virtual.sympa"        = mkDefault { source = virtual; };
-      "transport.sympa"      = mkDefault { source = transport; };
-      "etc/list_aliases.tt2" = mkDefault { source = listAliases; };
+      "virtual.sympa"        = lib.mkDefault { source = virtual; };
+      "transport.sympa"      = lib.mkDefault { source = transport; };
+      "etc/list_aliases.tt2" = lib.mkDefault { source = listAliases; };
     }
-    // (flip mapAttrs' cfg.domains (fqdn: domain:
-          nameValuePair "etc/${fqdn}/robot.conf" (mkDefault { source = robotConfig fqdn domain; })));
+    // (lib.flip lib.mapAttrs' cfg.domains (fqdn: domain:
+          lib.nameValuePair "etc/${fqdn}/robot.conf" (lib.mkDefault { source = robotConfig fqdn domain; })));
 
     environment = {
       systemPackages = [ pkg ];
@@ -416,14 +413,14 @@ in
 
       "d  /run/sympa                   0755 ${user} ${group} - -"
     ]
-    ++ (flip concatMap fqdns (fqdn: [
+    ++ (lib.flip lib.concatMap fqdns (fqdn: [
       "d  ${dataDir}/etc/${fqdn}       0700 ${user} ${group} - -"
       "d  ${dataDir}/list_data/${fqdn} 0700 ${user} ${group} - -"
     ]))
-    #++ (flip mapAttrsToList enabledFiles (k: v:
+    #++ (lib.flip lib.mapAttrsToList enabledFiles (k: v:
     #  "L+ ${dataDir}/${k}              -    -       -        - ${v.source}"
     #))
-    ++ (concatLists (flip mapAttrsToList enabledFiles (k: v: [
+    ++ (lib.concatLists (lib.flip lib.mapAttrsToList enabledFiles (k: v: [
       # sympa doesn't handle symlinks well (e.g. fails to create locks)
       # force-copy instead
       "R ${dataDir}/${k}              -    -       -        - -"
@@ -443,13 +440,13 @@ in
         umask 0077
 
         cp -f ${mainConfig} ${dataDir}/etc/sympa.conf
-        ${optionalString (cfg.database.passwordFile != null) ''
+        ${lib.optionalString (cfg.database.passwordFile != null) ''
           chmod u+w ${dataDir}/etc/sympa.conf
           echo -n "db_passwd " >> ${dataDir}/etc/sympa.conf
           cat ${cfg.database.passwordFile} >> ${dataDir}/etc/sympa.conf
         ''}
 
-        ${optionalString (cfg.mta.type == "postfix") ''
+        ${lib.optionalString (cfg.mta.type == "postfix") ''
           ${pkgs.postfix}/bin/postmap hash:${dataDir}/virtual.sympa
           ${pkgs.postfix}/bin/postmap hash:${dataDir}/transport.sympa
         ''}
@@ -478,7 +475,7 @@ in
       serviceConfig = sympaServiceConfig "task_manager";
     };
 
-    systemd.services.wwsympa = mkIf usingNginx {
+    systemd.services.wwsympa = lib.mkIf usingNginx {
       wantedBy = [ "multi-user.target" ];
       after = [ "sympa.service" ];
       serviceConfig = {
@@ -499,14 +496,14 @@ in
       } // commonServiceConfig;
     };
 
-    services.nginx.enable = mkIf usingNginx true;
-    services.nginx.virtualHosts = mkIf usingNginx (let
-      vHosts = unique (remove null (mapAttrsToList (_k: v: v.webHost) cfg.domains));
-      hostLocations = host: map (v: v.webLocation) (filter (v: v.webHost == host) (attrValues cfg.domains));
-      httpsOpts = optionalAttrs cfg.web.https { forceSSL = mkDefault true; enableACME = mkDefault true; };
+    services.nginx.enable = lib.mkIf usingNginx true;
+    services.nginx.virtualHosts = lib.mkIf usingNginx (let
+      vHosts = lib.unique (lib.remove null (lib.mapAttrsToList (_k: v: v.webHost) cfg.domains));
+      hostLocations = host: map (v: v.webLocation) (lib.filter (v: v.webHost == host) (lib.attrValues cfg.domains));
+      httpsOpts = lib.optionalAttrs cfg.web.https { forceSSL = lib.mkDefault true; enableACME = lib.mkDefault true; };
     in
-    genAttrs vHosts (host: {
-      locations = genAttrs (hostLocations host) (loc: {
+    lib.genAttrs vHosts (host: {
+      locations = lib.genAttrs (hostLocations host) (loc: {
         extraConfig = ''
           include ${config.services.nginx.package}/conf/fastcgi_params;
 
@@ -517,7 +514,7 @@ in
       };
     } // httpsOpts));
 
-    services.postfix = mkIf (cfg.mta.type == "postfix") {
+    services.postfix = lib.mkIf (cfg.mta.type == "postfix") {
       enable = true;
       recipientDelimiter = "+";
       config = {
@@ -561,9 +558,9 @@ in
       };
     };
 
-    services.mysql = optionalAttrs mysqlLocal {
+    services.mysql = lib.optionalAttrs mysqlLocal {
       enable = true;
-      package = mkDefault pkgs.mariadb;
+      package = lib.mkDefault pkgs.mariadb;
       ensureDatabases = [ cfg.database.name ];
       ensureUsers = [
         { name = cfg.database.user;
@@ -572,7 +569,7 @@ in
       ];
     };
 
-    services.postgresql = optionalAttrs pgsqlLocal {
+    services.postgresql = lib.optionalAttrs pgsqlLocal {
       enable = true;
       ensureDatabases = [ cfg.database.name ];
       ensureUsers = [
@@ -584,5 +581,5 @@ in
 
   };
 
-  meta.maintainers = with maintainers; [ mmilata sorki ];
+  meta.maintainers = with lib.maintainers; [ mmilata sorki ];
 }
