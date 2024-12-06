From: "Makuru" <Makuru@Makuru.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-resolved: add `Dns` option to allow users to use `DoT`.
Date: Fri, 06 Dec 2024 23:34:10 +0000
Message-ID: <362613.patch.9fbd4b2548a6@nixpkgs.nixlore.dev>
In-Reply-To: <362613@nixpkgs.nixlore.dev>
References: <362613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362613/commits/9fbd4b2548a68fc90be58be9fa4cc0caab66f5f6
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 65c00b694e0f..8d6966cbbddb 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -16,6 +16,8 @@ let
     ${optionalString (cfg.domains != [])
       "Domains=${concatStringsSep " " cfg.domains}"}
     LLMNR=${cfg.llmnr}
+    ${optionalString (cfg.dns != [])
+      "DNS=${concatStringsSep " " cfg.dns}"}
     DNSSEC=${cfg.dnssec}
     DNSOverTLS=${cfg.dnsovertls}
     ${config.services.resolved.extraConfig}
@@ -36,6 +38,17 @@ in
       '';
     };
 
+    services.resolved.dns = mkOption {
+      default = [ ];
+      # DoT over IPv6 seems to not work? 2620:fe::9#dns.quad9.net 2606:4700:4700::1111#one.one.one.one and 2001:4860:4860::8888#dns.google
+      example = [ "9.9.9.9#dns.quad9.net" "1.1.1.1#one.one.one.one" "8.8.8.8#dns.google" ];
+      type = types.listOf types.str;
+      description = ''
+        To enable validation of your DNS provider's server certificate,
+        include their hostname in the DNS setting in the format ip_address#hostname
+      '';
+    };
+
     services.resolved.fallbackDns = mkOption {
       default = null;
       example = [ "8.8.8.8" "2001:4860:4860::8844" ];
