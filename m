From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnsmasq: only configure files as needed
Date: Sun, 07 Jan 2024 18:31:27 +0000
Message-ID: <279430.patch.ea9bbadbc1fb@nixpkgs.nixlore.dev>
In-Reply-To: <279430@nixpkgs.nixlore.dev>
References: <279430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279430/commits/ea9bbadbc1fb2bcd7508471b446d8c3e6396233f
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was setting up a new machine with a tmpfs for root,
and noticed these files getting created even when unused by dnsmasq.
---
 nixos/modules/services/networking/dnsmasq.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 8d1ca36c38ed..ccc4b65fbe4b 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -129,10 +129,11 @@ in
 
     warnings = lib.optional (cfg.extraConfig != "") "Text based config is deprecated, dnsmasq now supports `services.dnsmasq.settings` for an attribute-set based config";
 
-    services.dnsmasq.settings = {
+    services.dnsmasq.settings = mkIf (cfg.settings ? "dhcp-range") {
       dhcp-leasefile = mkDefault "${stateDir}/dnsmasq.leases";
-      conf-file = mkDefault (optional cfg.resolveLocalQueries "/etc/dnsmasq-conf.conf");
-      resolv-file = mkDefault (optional cfg.resolveLocalQueries "/etc/dnsmasq-resolv.conf");
+    } // mkIf (cfg.resolveLocalQueries && config.networking.resolvconf.enable) {
+      conf-file = mkDefault "/etc/dnsmasq-conf.conf";
+      resolv-file = mkDefault "/etc/dnsmasq-resolv.conf";
     };
 
     networking.nameservers =
@@ -161,11 +162,13 @@ in
         after = [ "network.target" "systemd-resolved.service" ];
         wantedBy = [ "multi-user.target" ];
         path = [ dnsmasq ];
-        preStart = ''
+        preStart = lib.optionalString (cfg.settings ? "dhcp-range") ''
           mkdir -m 755 -p ${stateDir}
           touch ${stateDir}/dnsmasq.leases
           chown -R dnsmasq ${stateDir}
+        '' + lib.optionalString (cfg.resolveLocalQueries && config.networking.resolvconf.enable) ''
           touch /etc/dnsmasq-{conf,resolv}.conf
+        '' + ''
           dnsmasq --test
         '';
         serviceConfig = {
