From: "Charlie Collard" <charliecollard0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/services.openvpn: add package option
Date: Thu, 07 Nov 2024 19:32:41 +0000
Message-ID: <354301.patch.df946cc9a50c@nixpkgs.nixlore.dev>
In-Reply-To: <354301@nixpkgs.nixlore.dev>
References: <354301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354301/commits/df946cc9a50ca3d8007949a412136c01414848c4
X-GitHub-Login: charlie-collard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index 56b1f6f5ab8f..0e6c3f376a8d 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -6,8 +6,6 @@ let
 
   cfg = config.services.openvpn;
 
-  inherit (pkgs) openvpn;
-
   makeOpenVPNJob = cfg: name:
     let
 
@@ -64,7 +62,7 @@ let
 
       path = [ pkgs.iptables pkgs.iproute2 pkgs.nettools ];
 
-      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
+      serviceConfig.ExecStart = "@${cfg.package}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
       serviceConfig.Restart = "always";
       serviceConfig.Type = "notify";
     };
@@ -150,6 +148,8 @@ in
             '';
           };
 
+          package = lib.mkPackageOption pkgs "openvpn" { };
+
           up = mkOption {
             default = "";
             type = types.lines;
