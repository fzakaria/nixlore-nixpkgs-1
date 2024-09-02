From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openvpn: add extraArgs option
Date: Mon, 02 Sep 2024 13:58:28 +0000
Message-ID: <339016.patch.5e8cc2796282@nixpkgs.nixlore.dev>
In-Reply-To: <339016@nixpkgs.nixlore.dev>
References: <339016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339016/commits/5e8cc2796282a951dc81d49efd15903de0a7f157
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index fba6d5e48f92..d122390c88ca 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -64,7 +64,7 @@ let
 
       path = [ pkgs.iptables pkgs.iproute2 pkgs.nettools ];
 
-      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
+      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile} ${cfg.extraArgs}";
       serviceConfig.Restart = "always";
       serviceConfig.Type = "notify";
     };
@@ -181,6 +181,15 @@ in
             '';
           };
 
+          extraArgs = mkOption {
+            default = null;
+            type = listOf str;
+            description = ''
+              Additional command line arguments to pass to this OpenVPN instance.
+            '';
+            apply = lib.escapeShellArgs;
+          };
+
           authUserPass = mkOption {
             default = null;
             description = ''
