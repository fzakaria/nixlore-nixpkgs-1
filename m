From: "Rua" <ruawhitepaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/systemd-resolved: add mDNS support option, firewall opening
Date: Fri, 21 Feb 2025 15:29:59 +0000
Message-ID: <383973.patch.830691c4c730@nixpkgs.nixlore.dev>
In-Reply-To: <383973@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973/commits/830691c4c7300fcd1292c1639ca95ec61fd4604b
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 120 +++++++++++++++++++------
 1 file changed, 95 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 44d13a6fdd98..06deeb5eb14b 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -11,18 +11,68 @@ let
 
   dnsmasqResolve = config.services.dnsmasq.enable && config.services.dnsmasq.resolveLocalQueries;
 
-  resolvedConf = ''
-    [Resolve]
-    ${optionalString (
-      config.networking.nameservers != [ ]
-    ) "DNS=${concatStringsSep " " config.networking.nameservers}"}
-    ${optionalString (cfg.fallbackDns != null) "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
-    ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
-    LLMNR=${cfg.llmnr}
-    DNSSEC=${cfg.dnssec}
-    DNSOverTLS=${cfg.dnsovertls}
-    ${config.services.resolved.extraConfig}
-  '';
+  zeroConfOpts =
+    name:
+    types.submodule {
+      options = {
+        enable = {
+          default = true;
+          type = types.bool;
+          description = ''
+            Whether to enable ${name} support.
+          '';
+        };
+        resolveOnly = {
+          default = false;
+          type = types.bool;
+          description = ''
+            Only resolve, do not respond to incoming queries.
+          '';
+        };
+        openFirewall = {
+          default = true;
+          type = types.bool;
+          description = ''
+            Whether to open the firewall for the required UDP port.
+            Disabling this setting also disables discovering of network devices via the protocol.
+          '';
+        };
+      };
+    };
+
+  zeroConfDeprecatedOpts = [
+    "true"
+    "resolve"
+    "false"
+  ];
+
+  resolvedConf =
+    let
+      mkZeroConf =
+        option:
+        if !option.enable then
+          "false"
+        else if option.resolveOnly then
+          "resolve"
+        else
+          "true";
+
+      mkZeroConfDeprecated =
+        option: if builtins.elem option zeroConfDeprecatedOpts then option else mkZeroConf option;
+    in
+    ''
+      [Resolve]
+      ${optionalString (
+        config.networking.nameservers != [ ]
+      ) "DNS=${concatStringsSep " " config.networking.nameservers}"}
+      ${optionalString (cfg.fallbackDns != null) "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
+      ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
+      MulticastDNS=${mkZeroConf cfg.mdns}
+      LLMNR=${mkZeroConfDeprecated cfg.llmnr}
+      DNSSEC=${cfg.dnssec}
+      DNSOverTLS=${cfg.dnsovertls}
+      ${config.services.resolved.extraConfig}
+    '';
 
 in
 {
@@ -71,22 +121,19 @@ in
       '';
     };
 
+    services.resolved.mdns = mkOption {
+      type = zeroConfOpts "mDNS";
+      description = ''
+        Controls Multicast DNS (mDNS) support
+        (RFC 6762[2]) on the local host.
+      '';
+    };
+
     services.resolved.llmnr = mkOption {
-      default = "true";
-      example = "false";
-      type = types.enum [
-        "true"
-        "resolve"
-        "false"
-      ];
+      type = types.either (zeroConfOpts "LLMNR") (types.enum zeroConfDeprecatedOpts);
       description = ''
-        Controls Link-Local Multicast Name Resolution support
+        Controls Link-Local Multicast Name Resolution (LLMNR) support
         (RFC 4795) on the local host.
-
-        If set to
-        - `"true"`: Enables full LLMNR responder and resolver support.
-        - `"false"`: Disables both.
-        - `"resolve"`: Only resolution support is enabled, but responding is disabled.
       '';
     };
 
@@ -177,6 +224,14 @@ in
           assertion = !config.networking.useHostResolvConf;
           message = "Using host resolv.conf is not supported with systemd-resolved";
         }
+
+        {
+          assertion = !(cfg.mdns.enable && config.services.avahi.enable);
+          message = ''
+            mDNS resolution cannot be handled by both systemd-resolved and
+            Avahi at the same time.
+          '';
+        }
       ];
 
       users.users.systemd-resolve.group = "systemd-resolve";
@@ -214,6 +269,21 @@ in
 
       networking.resolvconf.package = pkgs.systemd;
 
+      networking.firewall =
+        let
+          mkZeroConf = option: option.enable && option.openFirewall;
+          mkZeroConfDeprecated =
+            option: if builtins.elem option zeroConfDeprecatedOpts then false else mkZeroConf option;
+        in
+        lib.mkMerge [
+          (mkIf (mkZeroConf cfg.mdns) {
+            allowedUDPPorts = [ 5353 ];
+          })
+
+          (mkIf (mkZeroConfDeprecated cfg.llmnr) {
+            allowedUDPPorts = [ 5355 ];
+          })
+        ];
     })
 
     (mkIf config.boot.initrd.services.resolved.enable {
