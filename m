From: "Antoine 'toinux' Wam" <toinux@maison.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/openvpn: configs supports list of customArguments
Date: Mon, 22 Jul 2024 22:59:36 +0000
Message-ID: <329265.patch.e81d72526814@nixpkgs.nixlore.dev>
In-Reply-To: <329265@nixpkgs.nixlore.dev>
References: <329265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329265/commits/e81d72526814bba7dea96f3d37c5d312d6d77083
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index 56b1f6f5ab8f..44f9da366f4c 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, utils, pkgs, ... }:
 
 with lib;
 
@@ -64,7 +64,7 @@ let
 
       path = [ pkgs.iptables pkgs.iproute2 pkgs.nettools ];
 
-      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
+      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile} ${utils.escapeSystemdExecArgs cfg.additionalArgs}";
       serviceConfig.Restart = "always";
       serviceConfig.Type = "notify";
     };
@@ -150,6 +150,16 @@ in
             '';
           };
 
+          additionalArgs = mkOption {
+            default = [ ];
+            example = ["--pkcs11-id" "$PKCS11ID"];
+            type = types.listOf types.str;
+            description = ''
+              Additional arguments passed to openvpn.
+              Can be used for e.g. custom PKCS options.
+            '';
+          };
+
           up = mkOption {
             default = "";
             type = types.lines;
