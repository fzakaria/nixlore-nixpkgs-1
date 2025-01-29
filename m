From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] (IN PROGRESS) conf to yaml conversion
Date: Wed, 29 Jan 2025 19:59:00 +0000
Message-ID: <377801.patch.3b09cad8dc0f@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/3b09cad8dc0f9a46fe9318c93dcd4136f1253d90
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/pdns-recursor.nix     | 398 ++++++++++--------
 1 file changed, 222 insertions(+), 176 deletions(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 3b554c7e31a1..3ea45d4317a2 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -10,191 +10,218 @@ with lib;
 let
   cfg = config.services.pdns-recursor;
 
-  oneOrMore = type: with types; either type (listOf type);
-  valueType =
-    with types;
-    oneOf [
-      int
-      str
-      bool
-      path
-    ];
-  configType = with types; attrsOf (nullOr (oneOrMore valueType));
-
-  toBool = val: if val then "yes" else "no";
-  serialize =
-    val:
-    with types;
-    if str.check val then
-      val
-    else if int.check val then
-      toString val
-    else if path.check val then
-      toString val
-    else if bool.check val then
-      toBool val
-    else if builtins.isList val then
-      (concatMapStringsSep "," serialize val)
-    else
-      "";
-
-  configDir = pkgs.writeTextDir "recursor.conf" (
-    concatStringsSep "\n" (flip mapAttrsToList cfg.settings (name: val: "${name}=${serialize val}"))
-  );
-
-  mkDefaultAttrs = mapAttrs (n: v: mkDefault v);
+  configFile = (settingsFormat.generate "recursor.yml" cfg.settings);
 
+  settingsFormat = pkgs.formats.yaml { };
 in
 {
   options.services.pdns-recursor = {
     enable = mkEnableOption "PowerDNS Recursor, a recursive DNS server";
 
-    dns.address = mkOption {
-      type = oneOrMore types.str;
-      default = [
-        "::"
-        "0.0.0.0"
-      ];
-      description = ''
-        IP addresses Recursor DNS server will bind to.
-      '';
+    carbon = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
     };
 
-    dns.port = mkOption {
-      type = types.port;
-      default = 53;
-      description = ''
-        Port number Recursor DNS server will bind to.
-      '';
+    dnssec = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          validation = mkOption {
+            type = types.enum [
+              "off"
+              "process-no-validate"
+              "process"
+              "log-fail"
+              "validate"
+            ];
+            default = "validate";
+            description = ''
+              Controls the level of DNSSEC processing done by the PowerDNS Recursor.
+              See https://doc.powerdns.com/md/recursor/dnssec/ for a detailed explanation.
+            '';
+          };
+        };
+      };
     };
 
-    dns.allowFrom = mkOption {
-      type = types.listOf types.str;
-      default = [
-        "127.0.0.0/8"
-        "10.0.0.0/8"
-        "100.64.0.0/10"
-        "169.254.0.0/16"
-        "192.168.0.0/16"
-        "172.16.0.0/12"
-        "::1/128"
-        "fc00::/7"
-        "fe80::/10"
-      ];
-      example = [
-        "0.0.0.0/0"
-        "::/0"
-      ];
-      description = ''
-        IP address ranges of clients allowed to make DNS queries.
-      '';
+    ecs = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
     };
 
-    api.address = mkOption {
-      type = types.str;
-      default = "0.0.0.0";
-      description = ''
-        IP address Recursor REST API server will bind to.
-      '';
+    incoming = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          allow_from = mkOption {
+            type = types.listOf types.str;
+            default = [
+              "127.0.0.0/8"
+              "10.0.0.0/8"
+              "100.64.0.0/10"
+              "169.254.0.0/16"
+              "192.168.0.0/16"
+              "172.16.0.0/12"
+              "::1/128"
+              "fc00::/7"
+              "fe80::/10"
+            ];
+            example = [
+              "0.0.0.0/0"
+              "::/0"
+            ];
+            description = ''
+              IP address ranges of clients allowed to make DNS queries.
+            '';
+          };
+
+          listen = mkOption {
+            type = listOf types.str;
+            default = [
+              "::"
+              "0.0.0.0"
+            ];
+            description = ''
+              IP addresses Recursor DNS server will bind to.
+            '';
+          };
+
+          port = mkOption {
+            type = types.port;
+            default = 53;
+            description = ''
+              Port number Recursor DNS server will bind to.
+            '';
+          };
+        };
+      };
     };
 
-    api.port = mkOption {
-      type = types.port;
-      default = 8082;
-      description = ''
-        Port number Recursor REST API server will bind to.
-      '';
+    logging = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
     };
 
-    api.allowFrom = mkOption {
-      type = types.listOf types.str;
-      default = [
-        "127.0.0.1"
-        "::1"
-      ];
-      example = [
-        "0.0.0.0/0"
-        "::/0"
-      ];
-      description = ''
-        IP address ranges of clients allowed to make API requests.
-      '';
+    nod = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
     };
 
-    exportHosts = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether to export names and IP addresses defined in /etc/hosts.
-      '';
+    outgoing = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
     };
 
-    forwardZones = mkOption {
-      type = types.attrs;
-      default = { };
-      description = ''
-        DNS zones to be forwarded to other authoritative servers.
-      '';
+    packetcache = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
     };
 
-    forwardZonesRecurse = mkOption {
-      type = types.attrs;
-      example = {
-        eth = "[::1]:5353";
+    recordcache = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
       };
-      default = { };
-      description = ''
-        DNS zones to be forwarded to other recursive servers.
-      '';
     };
 
-    dnssecValidation = mkOption {
-      type = types.enum [
-        "off"
-        "process-no-validate"
-        "process"
-        "log-fail"
-        "validate"
-      ];
-      default = "validate";
-      description = ''
-        Controls the level of DNSSEC processing done by the PowerDNS Recursor.
-        See https://doc.powerdns.com/md/recursor/dnssec/ for a detailed explanation.
-      '';
+    recursor = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          export_etc_hosts = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Whether to export names and IP addresses defined in /etc/hosts.
+            '';
+          };
+
+          forward_zones = mkOption {
+            type = types.attrs;
+            default = { };
+            description = ''
+              DNS zones to be forwarded to other authoritative servers.
+            '';
+          };
+
+          forward_zones_recurse = mkOption {
+            type = types.attrs;
+            example = {
+              eth = "[::1]:5353";
+            };
+            default = { };
+            description = ''
+              DNS zones to be forwarded to other recursive servers.
+            '';
+          };
+
+          serve_rfc1918 = mkOption {
+            type = types.bool;
+            default = true;
+            description = ''
+              Whether to directly resolve the RFC1918 reverse-mapping domains:
+              `10.in-addr.arpa`,
+              `168.192.in-addr.arpa`,
+              `16-31.172.in-addr.arpa`
+              This saves load on the AS112 servers.
+            '';
+          };
+        };
+      };
     };
 
-    serveRFC1918 = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to directly resolve the RFC1918 reverse-mapping domains:
-        `10.in-addr.arpa`,
-        `168.192.in-addr.arpa`,
-        `16-31.172.in-addr.arpa`
-        This saves load on the AS112 servers.
-      '';
+    snmp = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
     };
 
-    settings = mkOption {
-      type = configType;
-      default = { };
-      example = literalExpression ''
-        {
-          loglevel = 8;
-          log-common-errors = true;
-        }
-      '';
-      description = ''
-        PowerDNS Recursor settings. Use this option to configure Recursor
-        settings not exposed in a NixOS option or to bypass one.
-        See the full documentation at
-        <https://doc.powerdns.com/recursor/settings.html>
-        for the available options.
-      '';
+    webservice = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          address = mkOption {
+            type = types.str;
+            default = "0.0.0.0";
+            description = ''
+              IP address Recursor REST API server will bind to.
+            '';
+          };
+
+          port = mkOption {
+            type = types.port;
+            default = 8082;
+            description = ''
+              Port number Recursor REST API server will bind to.
+            '';
+          };
+
+          allow_from = mkOption {
+            type = types.listOf types.str;
+            default = [
+              "127.0.0.1"
+              "::1"
+            ];
+            example = [
+              "0.0.0.0/0"
+              "::/0"
+            ];
+            description = ''
+              IP address ranges of clients allowed to make API requests.
+            '';
+          };
+        };
+      };
     };
 
     luaConfig = mkOption {
-      type = types.lines;
+      type = settingsFormat.type;
       default = "";
       description = ''
         The content Lua configuration file for PowerDNS Recursor. See
@@ -205,28 +232,17 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.etc."pdns-recursor".source = configDir;
+    environment.etc."pdns-recursor".source = configFile;
 
-    services.pdns-recursor.settings = mkDefaultAttrs {
-      local-address = cfg.dns.address;
-      local-port = cfg.dns.port;
-      allow-from = cfg.dns.allowFrom;
-
-      webserver-address = cfg.api.address;
-      webserver-port = cfg.api.port;
-      webserver-allow-from = cfg.api.allowFrom;
-
-      forward-zones = mapAttrsToList (zone: uri: "${zone}.=${uri}") cfg.forwardZones;
-      forward-zones-recurse = mapAttrsToList (zone: uri: "${zone}.=${uri}") cfg.forwardZonesRecurse;
-      export-etc-hosts = cfg.exportHosts;
-      dnssec = cfg.dnssecValidation;
-      serve-rfc1918 = cfg.serveRFC1918;
-      lua-config-file = pkgs.writeText "recursor.lua" cfg.luaConfig;
-
-      daemon = false;
-      write-pid = false;
-      log-timestamp = false;
-      disable-syslog = true;
+    services.pdns-recursor.settings = mkDefault {
+      logging = {
+        disable_syslog = true;
+        timestamp = false;
+      };
+      recursor = {
+        lua_config_file = pkgs.writeText "recursor.lua" cfg.luaConfig;
+        write_pid = false;
+      };
     };
 
     systemd.packages = [ pkgs.pdns-recursor ];
@@ -237,7 +253,7 @@ in
       serviceConfig = {
         ExecStart = [
           ""
-          "${pkgs.pdns-recursor}/bin/pdns_recursor --config-dir=${configDir}"
+          "${pkgs.pdns-recursor}/bin/pdns_recursor --config-dir=${configFile}"
         ];
       };
     };
@@ -253,11 +269,41 @@ in
   };
 
   imports = [
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "dns"]
+      ["services" "pdns-recursor" "incoming"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "dns" "allowFrom"]
+      ["services" "pdns-recursor" "incoming" "allow_from"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "dns" "address"]
+      ["services" "pdns-recursor" "incoming" "listen"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "api"]
+      ["services" "pdns-recursor" "webservice"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "api" "allowFrom"]
+      ["services" "pdns-recursor" "webservice" "allow_from"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "exportHosts"]
+      ["services" "pdns-recursor" "recursor" "export_etc_hosts"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "forwardZones"]
+      ["services" "pdns-recursor" "recursor" "forward_zones"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "forwardZonesRecurse"]
+      ["services" "pdns-recursor" "recursor" "forward_zones_recurse"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "serveRFC1918"]
+      ["services" "pdns-recursor" "recursor" "serve_rfc1918"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "dnssecValidation"]
+      ["services" "pdns-recursor" "dnssec" "validation"])
     (mkRemovedOptionModule [
       "services"
       "pdns-recursor"
       "extraConfig"
-    ] "To change extra Recursor settings use services.pdns-recursor.settings instead.")
+    ] "Declare additional parameters in the format following the YAML format of the official documentation in services.pdns-recursor.settings.")
   ];
 
   meta.maintainers = with lib.maintainers; [ rnhmjoj ];
