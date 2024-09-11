From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/openvpn: add extraArgs option"
Date: Wed, 11 Sep 2024 16:59:50 +0000
Message-ID: <341223.patch.45dd09667ff9@nixpkgs.nixlore.dev>
In-Reply-To: <341223@nixpkgs.nixlore.dev>
References: <341223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341223/commits/45dd09667ff9b841f636f99a68384c10760bebbd
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index d122390c88ca..fba6d5e48f92 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -64,7 +64,7 @@ let
 
       path = [ pkgs.iptables pkgs.iproute2 pkgs.nettools ];
 
-      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile} ${cfg.extraArgs}";
+      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
       serviceConfig.Restart = "always";
       serviceConfig.Type = "notify";
     };
@@ -181,15 +181,6 @@ in
             '';
           };
 
-          extraArgs = mkOption {
-            default = null;
-            type = listOf str;
-            description = ''
-              Additional command line arguments to pass to this OpenVPN instance.
-            '';
-            apply = lib.escapeShellArgs;
-          };
-
           authUserPass = mkOption {
             default = null;
             description = ''
