From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/56] nixos/services.keepalived: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:30 +0000
Message-ID: <337780.patch.575a263149be@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/575a263149be54993c0648c4324cf4224dca19d5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/keepalived/default.nix         | 121 +++++++++---------
 .../keepalived/virtual-ip-options.nix         |  22 ++--
 .../keepalived/vrrp-instance-options.nix      |  60 +++++----
 .../keepalived/vrrp-script-options.nix        |  22 ++--
 4 files changed, 108 insertions(+), 117 deletions(-)

diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 01cb8817a94d..7c3fb2da0b04 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -1,14 +1,11 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.keepalived;
 
   keepalivedConf = pkgs.writeText "keepalived.conf" ''
     global_defs {
-      ${optionalString cfg.enableScriptSecurity "enable_script_security"}
+      ${lib.optionalString cfg.enableScriptSecurity "enable_script_security"}
       ${snmpGlobalDefs}
       ${cfg.extraGlobalDefs}
     }
@@ -28,7 +25,7 @@ let
     + optionalString enableTraps "enable_traps"
   );
 
-  vrrpScriptStr = concatStringsSep "\n" (map (s:
+  vrrpScriptStr = lib.concatStringsSep "\n" (map (s:
     ''
       vrrp_script ${s.name} {
         script "${s.script}"
@@ -37,47 +34,47 @@ let
         rise ${toString s.rise}
         timeout ${toString s.timeout}
         weight ${toString s.weight}
-        user ${s.user} ${optionalString (s.group != null) s.group}
+        user ${s.user} ${lib.optionalString (s.group != null) s.group}
 
         ${s.extraConfig}
       }
     ''
   ) vrrpScripts);
 
-  vrrpInstancesStr = concatStringsSep "\n" (map (i:
+  vrrpInstancesStr = lib.concatStringsSep "\n" (map (i:
     ''
       vrrp_instance ${i.name} {
         interface ${i.interface}
         state ${i.state}
         virtual_router_id ${toString i.virtualRouterId}
         priority ${toString i.priority}
-        ${optionalString i.noPreempt "nopreempt"}
+        ${lib.optionalString i.noPreempt "nopreempt"}
 
-        ${optionalString i.useVmac (
-          "use_vmac" + optionalString (i.vmacInterface != null) " ${i.vmacInterface}"
+        ${lib.optionalString i.useVmac (
+          "use_vmac" + lib.optionalString (i.vmacInterface != null) " ${i.vmacInterface}"
         )}
-        ${optionalString i.vmacXmitBase "vmac_xmit_base"}
+        ${lib.optionalString i.vmacXmitBase "vmac_xmit_base"}
 
-        ${optionalString (i.unicastSrcIp != null) "unicast_src_ip ${i.unicastSrcIp}"}
-        ${optionalString (builtins.length i.unicastPeers > 0) ''
+        ${lib.optionalString (i.unicastSrcIp != null) "unicast_src_ip ${i.unicastSrcIp}"}
+        ${lib.optionalString (builtins.length i.unicastPeers > 0) ''
           unicast_peer {
-            ${concatStringsSep "\n" i.unicastPeers}
+            ${lib.concatStringsSep "\n" i.unicastPeers}
           }
         ''}
 
         virtual_ipaddress {
-          ${concatMapStringsSep "\n" virtualIpLine i.virtualIps}
+          ${lib.concatMapStringsSep "\n" virtualIpLine i.virtualIps}
         }
 
-        ${optionalString (builtins.length i.trackScripts > 0) ''
+        ${lib.optionalString (builtins.length i.trackScripts > 0) ''
           track_script {
-            ${concatStringsSep "\n" i.trackScripts}
+            ${lib.concatStringsSep "\n" i.trackScripts}
           }
         ''}
 
-        ${optionalString (builtins.length i.trackInterfaces > 0) ''
+        ${lib.optionalString (builtins.length i.trackInterfaces > 0) ''
           track_interface {
-            ${concatStringsSep "\n" i.trackInterfaces}
+            ${lib.concatStringsSep "\n" i.trackInterfaces}
           }
         ''}
 
@@ -87,20 +84,20 @@ let
   ) vrrpInstances);
 
   virtualIpLine = ip: ip.addr
-    + optionalString (notNullOrEmpty ip.brd) " brd ${ip.brd}"
-    + optionalString (notNullOrEmpty ip.dev) " dev ${ip.dev}"
-    + optionalString (notNullOrEmpty ip.scope) " scope ${ip.scope}"
-    + optionalString (notNullOrEmpty ip.label) " label ${ip.label}";
+    + lib.optionalString (notNullOrEmpty ip.brd) " brd ${ip.brd}"
+    + lib.optionalString (notNullOrEmpty ip.dev) " dev ${ip.dev}"
+    + lib.optionalString (notNullOrEmpty ip.scope) " scope ${ip.scope}"
+    + lib.optionalString (notNullOrEmpty ip.label) " label ${ip.label}";
 
   notNullOrEmpty = s: !(s == null || s == "");
 
-  vrrpScripts = mapAttrsToList (name: config:
+  vrrpScripts = lib.mapAttrsToList (name: config:
     {
       inherit name;
     } // config
   ) cfg.vrrpScripts;
 
-  vrrpInstances = mapAttrsToList (iName: iConfig:
+  vrrpInstances = lib.mapAttrsToList (iName: iConfig:
     {
       name = iName;
     } // iConfig
@@ -122,8 +119,8 @@ let
     { assertion = !i.vmacXmitBase || i.useVmac;
       message = "services.keepalived.vrrpInstances.${i.name}.vmacXmitBase has no effect when services.keepalived.vrrpInstances.${i.name}.useVmac is not set.";
     }
-  ] ++ flatten (map (virtualIpAssertions i.name) i.virtualIps)
-    ++ flatten (map (vrrpScriptAssertion i.name) i.trackScripts);
+  ] ++ lib.flatten (map (virtualIpAssertions i.name) i.virtualIps)
+    ++ lib.flatten (map (vrrpScriptAssertion i.name) i.trackScripts);
 
   virtualIpAssertions = vrrpName: ip: [
     { assertion = ip.addr != "";
@@ -145,24 +142,24 @@ in
   options = {
     services.keepalived = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable Keepalived.
         '';
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to automatically allow VRRP and AH packets in the firewall.
         '';
       };
 
-      enableScriptSecurity = mkOption {
-        type = types.bool;
+      enableScriptSecurity = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Don't run scripts configured to be run as root if any part of the path is writable by a non-root user.
@@ -171,16 +168,16 @@ in
 
       snmp = {
 
-        enable = mkOption {
-          type = types.bool;
+        enable = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Whether to enable the builtin AgentX subagent.
           '';
         };
 
-        socket = mkOption {
-          type = types.nullOr types.str;
+        socket = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             Socket to use for connecting to SNMP master agent. If this value is
@@ -190,48 +187,48 @@ in
           '';
         };
 
-        enableKeepalived = mkOption {
-          type = types.bool;
+        enableKeepalived = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Enable SNMP handling of vrrp element of KEEPALIVED MIB.
           '';
         };
 
-        enableChecker = mkOption {
-          type = types.bool;
+        enableChecker = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Enable SNMP handling of checker element of KEEPALIVED MIB.
           '';
         };
 
-        enableRfc = mkOption {
-          type = types.bool;
+        enableRfc = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Enable SNMP handling of RFC2787 and RFC6527 VRRP MIBs.
           '';
         };
 
-        enableRfcV2 = mkOption {
-          type = types.bool;
+        enableRfcV2 = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Enable SNMP handling of RFC2787 VRRP MIB.
           '';
         };
 
-        enableRfcV3 = mkOption {
-          type = types.bool;
+        enableRfcV3 = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Enable SNMP handling of RFC6527 VRRP MIB.
           '';
         };
 
-        enableTraps = mkOption {
-          type = types.bool;
+        enableTraps = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Enable SNMP traps.
@@ -240,24 +237,24 @@ in
 
       };
 
-      vrrpScripts = mkOption {
-        type = types.attrsOf (types.submodule (import ./vrrp-script-options.nix {
+      vrrpScripts = lib.mkOption {
+        type = lib.types.attrsOf (lib.types.submodule (import ./vrrp-script-options.nix {
           inherit lib;
         }));
         default = {};
         description = "Declarative vrrp script config";
       };
 
-      vrrpInstances = mkOption {
-        type = types.attrsOf (types.submodule (import ./vrrp-instance-options.nix {
+      vrrpInstances = lib.mkOption {
+        type = lib.types.attrsOf (lib.types.submodule (import ./vrrp-instance-options.nix {
           inherit lib;
         }));
         default = {};
         description = "Declarative vhost config";
       };
 
-      extraGlobalDefs = mkOption {
-        type = types.lines;
+      extraGlobalDefs = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Extra lines to be added verbatim to the 'global_defs' block of the
@@ -265,16 +262,16 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Extra lines to be added verbatim to the configuration file.
         '';
       };
 
-      secretFile = mkOption {
-        type = types.nullOr types.path;
+      secretFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/run/keys/keepalived.env";
         description = ''
@@ -289,9 +286,9 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
-    assertions = flatten (map vrrpInstanceAssertions vrrpInstances);
+    assertions = lib.flatten (map vrrpInstanceAssertions vrrpInstances);
 
     networking.firewall = lib.mkIf cfg.openFirewall {
       extraCommands = ''
@@ -337,7 +334,7 @@ in
         ExecStart = "${pkgs.keepalived}/sbin/keepalived"
           + " -f ${finalConfigFile}"
           + " -p ${pidFile}"
-          + optionalString cfg.snmp.enable " --snmp";
+          + lib.optionalString cfg.snmp.enable " --snmp";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "always";
         RestartSec = "1s";
diff --git a/nixos/modules/services/networking/keepalived/virtual-ip-options.nix b/nixos/modules/services/networking/keepalived/virtual-ip-options.nix
index 36863d93736d..8d70ffa2b45c 100644
--- a/nixos/modules/services/networking/keepalived/virtual-ip-options.nix
+++ b/nixos/modules/services/networking/keepalived/virtual-ip-options.nix
@@ -1,42 +1,40 @@
 { lib }:
-
-with lib;
 {
   options = {
 
-    addr = mkOption {
-      type = types.str;
+    addr = lib.mkOption {
+      type = lib.types.str;
       description = ''
         IP address, optionally with a netmask: IPADDR[/MASK]
       '';
     };
 
-    brd = mkOption {
-      type = types.nullOr types.str;
+    brd = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
         The broadcast address on the interface.
       '';
     };
 
-    dev = mkOption {
-      type = types.nullOr types.str;
+    dev = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
         The name of the device to add the address to.
       '';
     };
 
-    scope = mkOption {
-      type = types.nullOr types.str;
+    scope = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
         The scope of the area where this address is valid.
       '';
     };
 
-    label = mkOption {
-      type = types.nullOr types.str;
+    label = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
         Each address may be tagged with a label string. In order to preserve
diff --git a/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix b/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
index 8f1799efcb55..361a717e4f43 100644
--- a/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
+++ b/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
@@ -1,18 +1,16 @@
 { lib }:
-
-with lib;
 {
   options = {
 
-    interface = mkOption {
-      type = types.str;
+    interface = lib.mkOption {
+      type = lib.types.str;
       description = ''
         Interface for inside_network, bound by vrrp.
       '';
     };
 
-    state = mkOption {
-      type = types.enum [
+    state = lib.mkOption {
+      type = lib.types.enum [
         "MASTER"
         "BACKUP"
       ];
@@ -24,16 +22,16 @@ with lib;
       '';
     };
 
-    virtualRouterId = mkOption {
-      type = types.ints.between 1 255;
+    virtualRouterId = lib.mkOption {
+      type = lib.types.ints.between 1 255;
       description = ''
         Arbitrary unique number 1..255. Used to differentiate multiple instances
         of vrrpd running on the same NIC (and hence same socket).
       '';
     };
 
-    priority = mkOption {
-      type = types.int;
+    priority = lib.mkOption {
+      type = lib.types.int;
       default = 100;
       description = ''
         For electing MASTER, highest priority wins. To be MASTER, make 50 more
@@ -41,8 +39,8 @@ with lib;
       '';
     };
 
-    noPreempt = mkOption {
-      type = types.bool;
+    noPreempt = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         VRRP will normally preempt a lower priority machine when a higher
@@ -53,16 +51,16 @@ with lib;
       '';
     };
 
-    useVmac = mkOption {
-      type = types.bool;
+    useVmac = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Use VRRP Virtual MAC.
       '';
     };
 
-    vmacInterface = mkOption {
-      type = types.nullOr types.str;
+    vmacInterface = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
         Name of the vmac interface to use. keepalived will come up with a name
@@ -70,16 +68,16 @@ with lib;
       '';
     };
 
-    vmacXmitBase = mkOption {
-      type = types.bool;
+    vmacXmitBase = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Send/Recv VRRP messages from base interface instead of VMAC interface.
       '';
     };
 
-    unicastSrcIp = mkOption {
-      type = types.nullOr types.str;
+    unicastSrcIp = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
         Default IP for binding vrrpd is the primary IP on interface. If you
@@ -88,8 +86,8 @@ with lib;
       '';
     };
 
-    unicastPeers = mkOption {
-      type = types.listOf types.str;
+    unicastPeers = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       description = ''
         Do not send VRRP adverts over VRRP multicast group. Instead it sends
@@ -100,9 +98,9 @@ with lib;
       '';
     };
 
-    virtualIps = mkOption {
-      type = types.listOf (
-        types.submodule (
+    virtualIps = lib.mkOption {
+      type = lib.types.listOf (
+        lib.types.submodule (
           import ./virtual-ip-options.nix {
             inherit lib;
           }
@@ -113,8 +111,8 @@ with lib;
       description = "Declarative vhost config";
     };
 
-    trackScripts = mkOption {
-      type = types.listOf types.str;
+    trackScripts = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
         "chk_cmd1"
@@ -123,8 +121,8 @@ with lib;
       description = "List of script names to invoke for health tracking.";
     };
 
-    trackInterfaces = mkOption {
-      type = types.listOf types.str;
+    trackInterfaces = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
         "eth0"
@@ -133,8 +131,8 @@ with lib;
       description = "List of network interfaces to monitor for health tracking.";
     };
 
-    extraConfig = mkOption {
-      type = types.lines;
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         Extra lines to be added verbatim to the vrrp_instance section.
diff --git a/nixos/modules/services/networking/keepalived/vrrp-script-options.nix b/nixos/modules/services/networking/keepalived/vrrp-script-options.nix
index 22e01b6509b2..0fce1e626784 100644
--- a/nixos/modules/services/networking/keepalived/vrrp-script-options.nix
+++ b/nixos/modules/services/networking/keepalived/vrrp-script-options.nix
@@ -1,59 +1,57 @@
 { lib }:
-
-with lib;
 with lib.types;
 {
   options = {
 
-    script = mkOption {
+    script = lib.mkOption {
       type = str;
-      example = literalExpression ''"''${pkgs.curl} -f http://localhost:80"'';
+      example = lib.literalExpression ''"''${pkgs.curl} -f http://localhost:80"'';
       description = "(Path of) Script command to execute followed by args, i.e. cmd [args]...";
     };
 
-    interval = mkOption {
+    interval = lib.mkOption {
       type = int;
       default = 1;
       description = "Seconds between script invocations.";
     };
 
-    timeout = mkOption {
+    timeout = lib.mkOption {
       type = int;
       default = 5;
       description = "Seconds after which script is considered to have failed.";
     };
 
-    weight = mkOption {
+    weight = lib.mkOption {
       type = int;
       default = 0;
       description = "Following a failure, adjust the priority by this weight.";
     };
 
-    rise = mkOption {
+    rise = lib.mkOption {
       type = int;
       default = 5;
       description = "Required number of successes for OK transition.";
     };
 
-    fall = mkOption {
+    fall = lib.mkOption {
       type = int;
       default = 3;
       description = "Required number of failures for KO transition.";
     };
 
-    user = mkOption {
+    user = lib.mkOption {
       type = str;
       default = "keepalived_script";
       description = "Name of user to run the script under.";
     };
 
-    group = mkOption {
+    group = lib.mkOption {
       type = nullOr str;
       default = null;
       description = "Name of group to run the script under. Defaults to user group.";
     };
 
-    extraConfig = mkOption {
+    extraConfig = lib.mkOption {
       type = lines;
       default = "";
       description = "Extra lines to be added verbatim to the vrrp_script section.";
