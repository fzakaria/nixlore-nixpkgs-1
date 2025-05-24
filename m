From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/librenms: add an option for syslog support
Date: Sat, 24 May 2025 14:06:45 +0000
Message-ID: <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
In-Reply-To: <410533@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533/commits/8a2252d9119742384813cb86db31bab9b74e8471
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/librenms.md | 18 ++++++++
 .../modules/services/monitoring/librenms.nix  | 42 +++++++++++++++++++
 nixos/tests/librenms.nix                      | 39 ++++++++++++++++-
 3 files changed, 98 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.md b/nixos/modules/services/monitoring/librenms.md
index 74ba27435b78..83ee9e92dbf3 100644
--- a/nixos/modules/services/monitoring/librenms.md
+++ b/nixos/modules/services/monitoring/librenms.md
@@ -74,3 +74,21 @@ When we want to extend that list we need to include the defaults as well, otherw
   };
 }
 ```
+
+## Ingest Syslog traffic
+
+It is a good security practice to ship logs to a remote system in case the system gets breaches so one can try to reconstruct the events even when the attacker deletes the logs on the compromised system.
+
+LibreNMS has support for Syslog built in but it isn't configured by default on NixOS.
+
+```nix
+{
+  networking.firewall.allowedTCPPorts = [
+    514 # Required for Syslog
+  ];
+  networking.firewall.allowedUDPPorts = [
+    514 # Required for Syslog
+  ];
+  services.librenms.ingest-syslog.enable = true;
+}
+```
diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index b56cd9384e4f..e9d1f329f9fe 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -43,6 +43,11 @@ let
     $sudo ${package}/artisan "$@"
   '';
 
+  libreNMSSyslogWrapper = pkgs.writeShellScriptBin "librenms-syslog" ''
+    cd ${package}
+    exec ${package.phpPackage}/bin/php ${package}/syslog.php "$@"
+  '';
+
   lnmsWrapper = pkgs.writeShellScriptBin "lnms" ''
     cd ${package}
     sudo=exec
@@ -337,6 +342,23 @@ in
       };
     };
 
+    ingestSyslog = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable a syslog-ng service on this LibreNMS instance in order to ingest and display Syslog traffic.
+        '';
+      };
+      syslogPort = mkOption {
+        type = types.port;
+        default = 514;
+        description = ''
+          Port accepting syslog traffic.
+        '';
+      };
+    };
+
     environmentFile = mkOption {
       type = types.nullOr types.str;
       default = null;
@@ -524,6 +546,26 @@ in
       // cfg.poolConfig;
     };
 
+    services.syslog-ng = lib.mkIf cfg.ingestSyslog.enable {
+      enable = true;
+      # Taken from here: https://docs.librenms.org/Extensions/Syslog/
+      extraConfig = ''
+        source s_net {
+          tcp(port(${toString cfg.ingestSyslog.syslogPort}) flags(syslog-protocol));
+          udp(port(${toString cfg.ingestSyslog.syslogPort}) flags(syslog-protocol));
+        };
+
+        destination d_librenms {
+          program("${libreNMSSyslogWrapper}/bin/librenms-syslog" template ("''$HOST||''$FACILITY||''$PRIORITY||''$LEVEL||''$TAG||''$R_YEAR-''$R_MONTH-''$R_DAY ''$R_HOUR:''$R_MIN:''$R_SEC||''$MSG||''$PROGRAM\n") template-escape(yes));
+        };
+
+        log {
+          source(s_net);
+          destination(d_librenms);
+        };
+      '';
+    };
+
     systemd.services.librenms-scheduler = {
       description = "LibreNMS Scheduler";
       path = [ pkgs.unixtools.whereis ];
diff --git a/nixos/tests/librenms.nix b/nixos/tests/librenms.nix
index d4aff22392cf..074adc11b46d 100644
--- a/nixos/tests/librenms.nix
+++ b/nixos/tests/librenms.nix
@@ -1,4 +1,9 @@
-{ pkgs, lib, ... }:
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
 
 let
   api_token = "f87f42114e44b63ad1b9e3c3d33d6fbe"; # random md5 hash
@@ -16,6 +21,10 @@ in
       jq
     ];
 
+    networking.firewall.allowedUDPPorts = [
+      514
+    ];
+
     services.librenms = {
       enable = true;
       hostname = "librenms";
@@ -33,6 +42,7 @@ in
       settings = {
         enable_billing = true;
       };
+      ingestSyslog.enable = true;
     };
 
     # systemd oneshot to create a dummy admin user and a API token for testing
@@ -76,11 +86,22 @@ in
         syslocation Testcity, Testcountry
         syscontact Testi mc Test <test@example.com>
       '';
+    };
 
+    services.rsyslogd = {
+      enable = true;
+      defaultConfig = ''
+        *.*  action(type="omfwd" target="librenms" port="${toString config.nodes.librenms.services.librenms.ingestSyslog.syslogPort}" protocol="udp"
+                    action.resumeRetryCount="100"
+                    queue.type="linkedList" queue.size="10000")
+      '';
     };
   };
 
   testScript = ''
+    import json
+    import time
+
     start_all()
 
     snmphost.wait_for_unit("snmpd.service")
@@ -97,5 +118,21 @@ in
 
     # wait until snmphost gets polled
     librenms.wait_until_succeeds("test $(curl -H 'X-Auth-Token: ${api_token}' http://localhost/api/v0/devices/snmphost | jq -Mr .devices[0].last_polled) != 'null'")
+
+    # wait until syslog messages appear
+    start = time.time()
+    timeout = 60
+    while True:
+        logs = json.loads(str(librenms.wait_until_succeeds("curl -H 'X-Auth-Token: ${api_token}' http://localhost/api/v0/logs/syslog/snmphost")))
+        try:
+            if logs['logs']:
+                assert logs['logs'][0]['msg']
+                break
+            elapsed = time.time() - start
+            if elapsed >= timeout:
+                raise TimeoutError
+            continue
+        except KeyError:
+            continue
   '';
 }
