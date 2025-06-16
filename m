From: =?utf-8?b?UMOpdGVyIEJvaG5lciAoeHp2Zik=?= <peter@bohner.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/services/zerotierone: add setting to auto-configure DNS
Date: Mon, 16 Jun 2025 00:02:17 +0000
Message-ID: <417102.patch.e64f6b49ffa3@nixpkgs.nixlore.dev>
In-Reply-To: <417102@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102/commits/e64f6b49ffa3d1df3ffbb1123b7109bbf1a3b147
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the boolean
services.zerotierone.generateSystemdNetworkdConfig
(and the related services.zerotierone.systemdManagerPackage)
which enables running zerotier-systemd-manager after starting zerotier.
This is done in postStart, because the connection needs to be established
for the zerotier-systemd-manager to work. Currently, this is done with
a sleep command. There may be a better way, but I think this suffices.
---
 .../services/networking/zerotierone.nix       | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index ebf800cf3f26..b61a1a33eb7a 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -38,6 +38,20 @@ in
 
   options.services.zerotierone.package = mkPackageOption pkgs "zerotierone" { };
 
+  options.services.zerotierone.systemdManagerPackage =
+    mkPackageOption pkgs "zerotier-systemd-manager"
+      { };
+
+  options.services.zerotierone.generateSystemdNetworkdConfig = mkOption {
+    default = false;
+    type = types.bool;
+    example = true;
+    description = ''
+      Generate the files necessary for resoltion of zerotier DNS names to work
+      with systemd-networkd using the zerotier-systemd-manager tool.
+    '';
+  };
+
   options.services.zerotierone.localConf = mkOption {
     default = { };
     description = ''
@@ -83,6 +97,16 @@ in
           ln -s ${localConfFile} ${localConfFilePath}
         '';
 
+      postStart = lib.optionalString cfg.generateSystemdNetworkdConfig ''
+        # zerotier-systemd-manager requires http://localhost:9993 to be available,
+        # which may take some short time.
+
+        sleep 5
+
+        # a failure of zerotier-systemd-manager should not take down the zerotierone service.
+        ${lib.getExe cfg.systemdManagerPackage} || true
+      '';
+
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/zerotier-one -p${toString cfg.port}";
         Restart = "always";
@@ -97,7 +121,9 @@ in
     # ZeroTier receives UDP transmissions
     networking.firewall.allowedUDPPorts = [ cfg.port ];
 
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [
+      cfg.package
+    ] ++ lib.optional cfg.generateSystemdNetworkdConfig cfg.systemdManagerPackage;
 
     # Prevent systemd from potentially changing the MAC address
     systemd.network.links."50-zerotier" = {
