From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add mount_postresql option to dex module
Date: Sat, 28 Oct 2023 06:52:24 +0000
Message-ID: <263900.patch.86dd074daf86@nixpkgs.nixlore.dev>
In-Reply-To: <263900@nixpkgs.nixlore.dev>
References: <263900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263900/commits/86dd074daf8610ed63670d8440b1a94ae483da77
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #262151
---
 nixos/modules/services/web-apps/dex.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
index 0c4a71c6dfe4..1d914ecf68ed 100644
--- a/nixos/modules/services/web-apps/dex.nix
+++ b/nixos/modules/services/web-apps/dex.nix
@@ -31,6 +31,14 @@ in
       '';
     };
 
+    mount_postgresql = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Should we automatically mount /var/run/postgresql for a local postgresql server?
+      '';
+    };
+
     settings = mkOption {
       type = settingsFormat.type;
       default = {};
@@ -70,7 +78,7 @@ in
     systemd.services.dex = {
       description = "dex identity provider";
       wantedBy = [ "multi-user.target" ];
-      after = [ "networking.target" ] ++ (optional (cfg.settings.storage.type == "postgres") "postgresql.service");
+      after = [ "networking.target" ] ++ optional cfg.mount_postgresql "postgresql.service";
       path = with pkgs; [ replace-secret ];
       serviceConfig = {
         ExecStart = "${pkgs.dex-oidc}/bin/dex serve /run/dex/config.yaml";
@@ -90,7 +98,7 @@ in
           "-/etc/resolv.conf"
           "-/etc/ssl/certs/ca-certificates.crt"
         ];
-        BindPaths = optional (cfg.settings.storage.type == "postgres") "/var/run/postgresql";
+        BindPaths = optional cfg.mount_postgresql "/var/run/postgresql";
         CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
         # ProtectClock= adds DeviceAllow=char-rtc r
         DeviceAllow = "";
