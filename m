From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] (IN PROGRESS) typo/test/release note
Date: Wed, 29 Jan 2025 19:59:02 +0000
Message-ID: <377801.patch.c4954a5f5aa4@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/c4954a5f5aa49c164143327b36d8c72910f88279
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/services/networking/ncdns.nix   |   2 +-
 .../services/networking/pdns-recursor.nix     | 217 +++++++++---------
 nixos/tests/pdns-recursor.nix                 |   4 +-
 4 files changed, 116 insertions(+), 109 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index a0058d668277..b5f1491b3ad5 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -458,6 +458,8 @@
 
 - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
 
+- `services.pdns-recursor` restructured to respect/generate the new YAML format (https://docs.powerdns.com/recursor/yamlsettings.html)
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ```{=include=} sections
diff --git a/nixos/modules/services/networking/ncdns.nix b/nixos/modules/services/networking/ncdns.nix
index 115726381eb7..af309ccba03e 100644
--- a/nixos/modules/services/networking/ncdns.nix
+++ b/nixos/modules/services/networking/ncdns.nix
@@ -199,7 +199,7 @@ in
   config = lib.mkIf cfg.enable {
 
     services.pdns-recursor = lib.mkIf cfgs.pdns-recursor.resolveNamecoin {
-      forwardZonesRecurse.bit = "${cfg.address}:${toString cfg.port}";
+      settings.recursor.forward_zones_recurse.bit = "${cfg.address}:${toString cfg.port}";
       luaConfig =
         if cfg.dnssec.enable
           then ''readTrustAnchorsFromFile("${cfg.dnssec.keys.public}")''
diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 225429b96c6a..6e75c468e33a 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -102,123 +102,123 @@ in
                 };
               };
             };
+          };
 
-            logging = mkOption {
-              type = types.submodule {
-                freeformType = settingsFormat.type;
-              };
+          logging = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
             };
+          };
 
-            nod = mkOption {
-              type = types.submodule {
-                freeformType = settingsFormat.type;
-              };
+          nod = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
             };
+          };
 
-            outgoing = mkOption {
-              type = types.submodule {
-                freeformType = settingsFormat.type;
-              };
+          outgoing = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
             };
+          };
 
-            packetcache = mkOption {
-              type = types.submodule {
-                freeformType = settingsFormat.type;
-              };
+          packetcache = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
             };
+          };
 
-            recordcache = mkOption {
-              type = types.submodule {
-                freeformType = settingsFormat.type;
-              };
+          recordcache = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
             };
+          };
 
-            recursor = mkOption {
-              type = types.submodule {
-                freeformType = settingsFormat.type;
-                options = {
-                  export_etc_hosts = mkOption {
-                    type = types.bool;
-                    default = false;
-                    description = ''
-                      Whether to export names and IP addresses defined in /etc/hosts.
-                    '';
-                  };
+          recursor = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+              options = {
+                export_etc_hosts = mkOption {
+                  type = types.bool;
+                  default = false;
+                  description = ''
+                    Whether to export names and IP addresses defined in /etc/hosts.
+                  '';
+                };
 
-                  forward_zones = mkOption {
-                    type = types.attrs;
-                    default = { };
-                    description = ''
-                      DNS zones to be forwarded to other authoritative servers.
-                    '';
-                  };
+                forward_zones = mkOption {
+                  type = types.attrs;
+                  default = { };
+                  description = ''
+                    DNS zones to be forwarded to other authoritative servers.
+                  '';
+                };
 
-                  forward_zones_recurse = mkOption {
-                    type = types.attrs;
-                    example = {
-                      eth = "[::1]:5353";
-                    };
-                    default = { };
-                    description = ''
-                      DNS zones to be forwarded to other recursive servers.
-                    '';
+                forward_zones_recurse = mkOption {
+                  type = types.attrs;
+                  example = {
+                    eth = "[::1]:5353";
                   };
+                  default = { };
+                  description = ''
+                    DNS zones to be forwarded to other recursive servers.
+                  '';
+                };
 
-                  serve_rfc1918 = mkOption {
-                    type = types.bool;
-                    default = true;
-                    description = ''
-                      Whether to directly resolve the RFC1918 reverse-mapping domains:
-                      `10.in-addr.arpa`,
-                      `168.192.in-addr.arpa`,
-                      `16-31.172.in-addr.arpa`
-                      This saves load on the AS112 servers.
-                    '';
-                  };
+                serve_rfc1918 = mkOption {
+                  type = types.bool;
+                  default = true;
+                  description = ''
+                    Whether to directly resolve the RFC1918 reverse-mapping domains:
+                    `10.in-addr.arpa`,
+                    `168.192.in-addr.arpa`,
+                    `16-31.172.in-addr.arpa`
+                    This saves load on the AS112 servers.
+                  '';
                 };
               };
             };
+          };
 
-            snmp = mkOption {
-              type = types.submodule {
-                freeformType = settingsFormat.type;
-              };
+          snmp = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
             };
+          };
 
-            webservice = mkOption {
-              type = types.submodule {
-                freeformType = settingsFormat.type;
-                options = {
-                  address = mkOption {
-                    type = types.str;
-                    default = "0.0.0.0";
-                    description = ''
-                      IP address Recursor REST API server will bind to.
-                    '';
-                  };
+          webservice = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+              options = {
+                address = mkOption {
+                  type = types.str;
+                  default = "0.0.0.0";
+                  description = ''
+                    IP address Recursor REST API server will bind to.
+                  '';
+                };
 
-                  port = mkOption {
-                    type = types.port;
-                    default = 8082;
-                    description = ''
-                      Port number Recursor REST API server will bind to.
-                    '';
-                  };
+                port = mkOption {
+                  type = types.port;
+                  default = 8082;
+                  description = ''
+                    Port number Recursor REST API server will bind to.
+                  '';
+                };
 
-                  allow_from = mkOption {
-                    type = types.listOf types.str;
-                    default = [
-                      "127.0.0.1"
-                      "::1"
-                    ];
-                    example = [
-                      "0.0.0.0/0"
-                      "::/0"
-                    ];
-                    description = ''
-                      IP address ranges of clients allowed to make API requests.
-                    '';
-                  };
+                allow_from = mkOption {
+                  type = types.listOf types.str;
+                  default = [
+                    "127.0.0.1"
+                    "::1"
+                  ];
+                  example = [
+                    "0.0.0.0/0"
+                    "::/0"
+                  ];
+                  description = ''
+                    IP address ranges of clients allowed to make API requests.
+                  '';
                 };
               };
             };
@@ -279,35 +279,38 @@ in
 
   imports = [
     (mkRenamedOptionModule
-      ["services" "pdns-recursor" "dns"]
-      ["services" "pdns-recursor" "incoming"])
+      ["services" "pdns-recursor" "dns" "address"]
+      ["services" "pdns-recursor" "settings" "incoming" "listen"])
     (mkRenamedOptionModule
       ["services" "pdns-recursor" "dns" "allowFrom"]
-      ["services" "pdns-recursor" "incoming" "allow_from"])
+      ["services" "pdns-recursor" "settings" "incoming" "allow_from"])
     (mkRenamedOptionModule
-      ["services" "pdns-recursor" "dns" "address"]
-      ["services" "pdns-recursor" "incoming" "listen"])
+      ["services" "pdns-recursor" "dns" "port"]
+      ["services" "pdns-recursor" "settings" "incoming" "port"])
     (mkRenamedOptionModule
-      ["services" "pdns-recursor" "api"]
-      ["services" "pdns-recursor" "webservice"])
+      ["services" "pdns-recursor" "api" "address"]
+      ["services" "pdns-recursor" "settings" "webservice" "address"])
     (mkRenamedOptionModule
       ["services" "pdns-recursor" "api" "allowFrom"]
-      ["services" "pdns-recursor" "webservice" "allow_from"])
+      ["services" "pdns-recursor" "settings" "webservice" "allow_from"])
+    (mkRenamedOptionModule
+      ["services" "pdns-recursor" "api" "port"]
+      ["services" "pdns-recursor" "settings" "webservice" "port"])
     (mkRenamedOptionModule
       ["services" "pdns-recursor" "exportHosts"]
-      ["services" "pdns-recursor" "recursor" "export_etc_hosts"])
+      ["services" "pdns-recursor" "settings" "recursor" "export_etc_hosts"])
     (mkRenamedOptionModule
       ["services" "pdns-recursor" "forwardZones"]
-      ["services" "pdns-recursor" "recursor" "forward_zones"])
+      ["services" "pdns-recursor" "settings" "recursor" "forward_zones"])
     (mkRenamedOptionModule
       ["services" "pdns-recursor" "forwardZonesRecurse"]
-      ["services" "pdns-recursor" "recursor" "forward_zones_recurse"])
+      ["services" "pdns-recursor" "settings" "recursor" "forward_zones_recurse"])
     (mkRenamedOptionModule
       ["services" "pdns-recursor" "serveRFC1918"]
-      ["services" "pdns-recursor" "recursor" "serve_rfc1918"])
+      ["services" "pdns-recursor" "settings" "recursor" "serve_rfc1918"])
     (mkRenamedOptionModule
       ["services" "pdns-recursor" "dnssecValidation"]
-      ["services" "pdns-recursor" "dnssec" "validation"])
+      ["services" "pdns-recursor" "settings" "dnssec" "validation"])
     (mkRemovedOptionModule [
       "services"
       "pdns-recursor"
diff --git a/nixos/tests/pdns-recursor.nix b/nixos/tests/pdns-recursor.nix
index 42a227ae8eb5..e2e377ef56fe 100644
--- a/nixos/tests/pdns-recursor.nix
+++ b/nixos/tests/pdns-recursor.nix
@@ -7,7 +7,9 @@ import ./make-test-python.nix (
       { ... }:
       {
         services.pdns-recursor.enable = true;
-        services.pdns-recursor.exportHosts = true;
+        services.pdns-recursor.settings = {
+          export_etc_hosts = true;
+        };
         networking.hosts."192.0.2.1" = [ "example.com" ];
       };
 
