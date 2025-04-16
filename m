From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-resolved: add RFC6762 (MuilticastDNS) support
Date: Wed, 16 Apr 2025 07:47:28 +0000
Message-ID: <399101.patch.758a00fdbab0@nixpkgs.nixlore.dev>
In-Reply-To: <399101@nixpkgs.nixlore.dev>
References: <399101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399101/commits/758a00fdbab06fefbbe6c15e68219709d55f95f3
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 44d13a6fdd98..cfc69d1f3192 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -19,6 +19,7 @@ let
     ${optionalString (cfg.fallbackDns != null) "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
     ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
     LLMNR=${cfg.llmnr}
+    MulticastDNS=${cfg.multicastdns}
     DNSSEC=${cfg.dnssec}
     DNSOverTLS=${cfg.dnsovertls}
     ${config.services.resolved.extraConfig}
@@ -87,6 +88,31 @@ in
         - `"true"`: Enables full LLMNR responder and resolver support.
         - `"false"`: Disables both.
         - `"resolve"`: Only resolution support is enabled, but responding is disabled.
+
+        Note that systemd-networkd.service(8) also maintains per-link Multicast DNS settings.
+        Multicast DNS will be enabled on a link only if the per-link and the global setting is on.
+      '';
+    };
+
+    services.resolved.multicastdns = mkOption {
+      default = "true";
+      example = "false";
+      type = types.enum [
+        "true"
+        "resolve"
+        "false"
+      ];
+      description = ''
+        Controls Link-Local Multicast Name Resolution support
+        (RFC 6762) on the local host.
+
+        If set to
+        - `"true"`: Enables full MulticastDNS responder and resolver support.
+        - `"false"`: Disables both.
+        - `"resolve"`: Only resolution support is enabled, but responding is disabled.
+
+        Note that systemd-networkd.service(8) also maintains per-link Multicast DNS settings.
+        Multicast DNS will be enabled on a link only if the per-link and the global setting is on.
       '';
     };
 
