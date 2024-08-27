From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/56] nixos/services.printing: remove `with lib;`
Date: Tue, 27 Aug 2024 19:59:04 +0000
Message-ID: <337780.patch.c5d5b0d849e3@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/c5d5b0d849e3452b8f1e0c0fb8ae41ebe834ab00
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cupsd.nix | 135 +++++++++++-----------
 1 file changed, 66 insertions(+), 69 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 543522c534b4..7996ef8c1b24 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   inherit (pkgs) cups-pk-helper libcupsfilters cups-filters xdg-utils;
@@ -73,7 +70,7 @@ let
   '';
 
   cupsdFile = writeConf "cupsd.conf" ''
-    ${concatMapStrings (addr: ''
+    ${lib.concatMapStrings (addr: ''
       Listen ${addr}
     '') cfg.listenAddresses}
     Listen /run/cups/cups.sock
@@ -98,33 +95,33 @@ let
       cupsdFile
       (writeConf "client.conf" cfg.clientConf)
       (writeConf "snmp.conf" cfg.snmpConf)
-    ] ++ optional cfg.browsed.enable browsedFile
+    ] ++ lib.optional cfg.browsed.enable browsedFile
       ++ cfg.drivers;
     pathsToLink = [ "/etc/cups" ];
     ignoreCollisions = true;
   };
 
-  filterGutenprint = filter (pkg: pkg.meta.isGutenprint or false == true);
-  containsGutenprint = pkgs: length (filterGutenprint pkgs) > 0;
-  getGutenprint = pkgs: head (filterGutenprint pkgs);
+  filterGutenprint = lib.filter (pkg: pkg.meta.isGutenprint or false == true);
+  containsGutenprint = pkgs: lib.length (filterGutenprint pkgs) > 0;
+  getGutenprint = pkgs: lib.head (filterGutenprint pkgs);
 
   parsePorts = addresses: let
-    splitAddress = addr: strings.splitString ":" addr;
+    splitAddress = addr: lib.strings.splitString ":" addr;
     extractPort = addr: builtins.foldl' (a: b: b) "" (splitAddress addr);
   in
-    builtins.map (address: strings.toInt (extractPort address)) addresses;
+    builtins.map (address: lib.strings.toInt (extractPort address)) addresses;
 
 in
 
 {
 
   imports = [
-    (mkChangedOptionModule [ "services" "printing" "gutenprint" ] [ "services" "printing" "drivers" ]
+    (lib.mkChangedOptionModule [ "services" "printing" "gutenprint" ] [ "services" "printing" "drivers" ]
       (config:
-        let enabled = getAttrFromPath [ "services" "printing" "gutenprint" ] config;
+        let enabled = lib.getAttrFromPath [ "services" "printing" "gutenprint" ] config;
         in if enabled then [ pkgs.gutenprint ] else [ ]))
-    (mkRemovedOptionModule [ "services" "printing" "cupsFilesConf" ] "")
-    (mkRemovedOptionModule [ "services" "printing" "cupsdConf" ] "")
+    (lib.mkRemovedOptionModule [ "services" "printing" "cupsFilesConf" ] "")
+    (lib.mkRemovedOptionModule [ "services" "printing" "cupsdConf" ] "")
   ];
 
   ###### interface
@@ -132,8 +129,8 @@ in
   options = {
     services.printing = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable printing support through the CUPS daemon.
@@ -142,8 +139,8 @@ in
 
       package = lib.mkPackageOption pkgs "cups" {};
 
-      stateless = mkOption {
-        type = types.bool;
+      stateless = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           If set, all state directories relating to CUPS will be removed on
@@ -151,8 +148,8 @@ in
         '';
       };
 
-      startWhenNeeded = mkOption {
-        type = types.bool;
+      startWhenNeeded = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           If set, CUPS is socket-activated; that is,
@@ -161,8 +158,8 @@ in
         '';
       };
 
-      listenAddresses = mkOption {
-        type = types.listOf types.str;
+      listenAddresses = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ "localhost:631" ];
         example = [ "*:631" ];
         description = ''
@@ -170,18 +167,18 @@ in
         '';
       };
 
-      allowFrom = mkOption {
-        type = types.listOf types.str;
+      allowFrom = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ "localhost" ];
         example = [ "all" ];
-        apply = concatMapStringsSep "\n" (x: "Allow ${x}");
+        apply = lib.concatMapStringsSep "\n" (x: "Allow ${x}");
         description = ''
           From which hosts to allow unconditional access.
         '';
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to open the firewall for TCP ports specified in
@@ -189,8 +186,8 @@ in
         '';
       };
 
-      bindirCmds = mkOption {
-        type = types.lines;
+      bindirCmds = lib.mkOption {
+        type = lib.types.lines;
         internal = true;
         default = "";
         description = ''
@@ -199,32 +196,32 @@ in
         '';
       };
 
-      defaultShared = mkOption {
-        type = types.bool;
+      defaultShared = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Specifies whether local printers are shared by default.
         '';
       };
 
-      browsing = mkOption {
-        type = types.bool;
+      browsing = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Specifies whether shared printers are advertised.
         '';
       };
 
-      webInterface = mkOption {
-        type = types.bool;
+      webInterface = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Specifies whether the web interface is enabled.
         '';
       };
 
-      logLevel = mkOption {
-        type = types.str;
+      logLevel = lib.mkOption {
+        type = lib.types.str;
         default = "info";
         example = "debug";
         description = ''
@@ -232,8 +229,8 @@ in
         '';
       };
 
-      extraFilesConf = mkOption {
-        type = types.lines;
+      extraFilesConf = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Extra contents of the configuration file of the CUPS daemon
@@ -241,8 +238,8 @@ in
         '';
       };
 
-      extraConf = mkOption {
-        type = types.lines;
+      extraConf = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         example =
           ''
@@ -255,8 +252,8 @@ in
         '';
       };
 
-      clientConf = mkOption {
-        type = types.lines;
+      clientConf = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         example =
           ''
@@ -269,10 +266,10 @@ in
         '';
       };
 
-      browsed.enable = mkOption {
-        type = types.bool;
+      browsed.enable = lib.mkOption {
+        type = lib.types.bool;
         default = config.services.avahi.enable;
-        defaultText = literalExpression "config.services.avahi.enable";
+        defaultText = lib.literalExpression "config.services.avahi.enable";
         description = ''
           Whether to enable the CUPS Remote Printer Discovery (browsed) daemon.
         '';
@@ -280,8 +277,8 @@ in
 
       browsed.package = lib.mkPackageOption pkgs "cups-browsed" {};
 
-      browsedConf = mkOption {
-        type = types.lines;
+      browsedConf = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         example =
           ''
@@ -293,8 +290,8 @@ in
         '';
       };
 
-      snmpConf = mkOption {
-        type = types.lines;
+      snmpConf = lib.mkOption {
+        type = lib.types.lines;
         default = ''
           Address @LOCAL
         '';
@@ -304,10 +301,10 @@ in
         '';
       };
 
-      drivers = mkOption {
-        type = types.listOf types.path;
+      drivers = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
         default = [];
-        example = literalExpression "with pkgs; [ gutenprint hplip splix ]";
+        example = lib.literalExpression "with pkgs; [ gutenprint hplip splix ]";
         description = ''
           CUPS drivers to use. Drivers provided by CUPS, cups-filters,
           Ghostscript and Samba are added unconditionally. If this list contains
@@ -318,8 +315,8 @@ in
         '';
       };
 
-      tempDir = mkOption {
-        type = types.path;
+      tempDir = lib.mkOption {
+        type = lib.types.path;
         default = "/tmp";
         example = "/tmp/cups";
         description = ''
@@ -333,7 +330,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.printing.enable {
+  config = lib.mkIf config.services.printing.enable {
 
     users.users.cups =
       { uid = config.ids.uids.cups;
@@ -343,14 +340,14 @@ in
 
     # We need xdg-open (part of xdg-utils) for the desktop-file to proper open the users default-browser when opening "Manage Printing"
     # https://github.com/NixOS/nixpkgs/pull/237994#issuecomment-1597510969
-    environment.systemPackages = [ cups.out xdg-utils ] ++ optional polkitEnabled cups-pk-helper;
+    environment.systemPackages = [ cups.out xdg-utils ] ++ lib.optional polkitEnabled cups-pk-helper;
     environment.etc.cups.source = "/var/lib/cups";
 
-    services.dbus.packages = [ cups.out ] ++ optional polkitEnabled cups-pk-helper;
+    services.dbus.packages = [ cups.out ] ++ lib.optional polkitEnabled cups-pk-helper;
     services.udev.packages = cfg.drivers;
 
     # Allow passwordless printer admin for members of wheel group
-    security.polkit.extraConfig = mkIf polkitEnabled ''
+    security.polkit.extraConfig = lib.mkIf polkitEnabled ''
       polkit.addRule(function(action, subject) {
           if (action.id == "org.opensuse.cupspkhelper.mechanism.all-edit" &&
               subject.isInGroup("wheel")){
@@ -370,14 +367,14 @@ in
 
     systemd.packages = [ cups.out ];
 
-    systemd.sockets.cups = mkIf cfg.startWhenNeeded {
+    systemd.sockets.cups = lib.mkIf cfg.startWhenNeeded {
       wantedBy = [ "sockets.target" ];
       listenStreams = [ "" "/run/cups/cups.sock" ]
-        ++ map (x: replaceStrings ["localhost"] ["127.0.0.1"] (removePrefix "*:" x)) cfg.listenAddresses;
+        ++ map (x: lib.replaceStrings ["localhost"] ["127.0.0.1"] (lib.removePrefix "*:" x)) cfg.listenAddresses;
     };
 
     systemd.services.cups =
-      { wantedBy = optionals (!cfg.startWhenNeeded) [ "multi-user.target" ];
+      { wantedBy = lib.optionals (!cfg.startWhenNeeded) [ "multi-user.target" ];
         wants = [ "network.target" ];
         after = [ "network.target" ];
 
@@ -417,7 +414,7 @@ in
             [ ! -e /var/lib/cups/path ] && \
               ln -s ${bindir} /var/lib/cups/path
 
-            ${optionalString (containsGutenprint cfg.drivers) ''
+            ${lib.optionalString (containsGutenprint cfg.drivers) ''
               if [ -d /var/lib/cups/ppd ]; then
                 ${getGutenprint cfg.drivers}/bin/cups-genppdupdate -p /var/lib/cups/ppd
               fi
@@ -427,14 +424,14 @@ in
           serviceConfig.PrivateTmp = true;
       };
 
-    systemd.services.cups-browsed = mkIf cfg.browsed.enable
+    systemd.services.cups-browsed = lib.mkIf cfg.browsed.enable
       { description = "CUPS Remote Printer Discovery";
 
         wantedBy = [ "multi-user.target" ];
-        wants = [ "avahi-daemon.service" ] ++ optional (!cfg.startWhenNeeded) "cups.service";
-        bindsTo = [ "avahi-daemon.service" ] ++ optional (!cfg.startWhenNeeded) "cups.service";
-        partOf = [ "avahi-daemon.service" ] ++ optional (!cfg.startWhenNeeded) "cups.service";
-        after = [ "avahi-daemon.service" ] ++ optional (!cfg.startWhenNeeded) "cups.service";
+        wants = [ "avahi-daemon.service" ] ++ lib.optional (!cfg.startWhenNeeded) "cups.service";
+        bindsTo = [ "avahi-daemon.service" ] ++ lib.optional (!cfg.startWhenNeeded) "cups.service";
+        partOf = [ "avahi-daemon.service" ] ++ lib.optional (!cfg.startWhenNeeded) "cups.service";
+        after = [ "avahi-daemon.service" ] ++ lib.optional (!cfg.startWhenNeeded) "cups.service";
 
         path = [ cups ];
 
@@ -491,7 +488,7 @@ in
 
     networking.firewall = let
       listenPorts = parsePorts cfg.listenAddresses;
-    in mkIf cfg.openFirewall {
+    in lib.mkIf cfg.openFirewall {
       allowedTCPPorts = listenPorts;
     };
 
