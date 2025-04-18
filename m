From: "Riccardo Sacchetto" <rsacchetto@nexxontech.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/immersed: add option to open firewall ports
Date: Fri, 18 Apr 2025 15:09:54 +0000
Message-ID: <399766.patch.aa2ccac11498@nixpkgs.nixlore.dev>
In-Reply-To: <399766@nixpkgs.nixlore.dev>
References: <399766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399766/commits/aa2ccac114986608f365207a587ed122dde5b4e0
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/immersed.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/programs/immersed.nix b/nixos/modules/programs/immersed.nix
index 0fb217b91d54..53c984c74c9f 100644
--- a/nixos/modules/programs/immersed.nix
+++ b/nixos/modules/programs/immersed.nix
@@ -26,6 +26,12 @@ in
     programs.immersed = {
       enable = lib.mkEnableOption "immersed";
 
+      openPorts = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to open firewall ports for Immersed";
+      };
+
       package = lib.mkPackageOption pkgs "immersed" { };
     };
   };
@@ -43,6 +49,15 @@ in
     };
 
     environment.systemPackages = [ cfg.package ];
+
+    # https://immersed.helpscoutdocs.com/article/23-connection-troubleshooting-linux
+    networking.firewall = lib.mkIf cfg.openPorts {
+      allowedTCPPorts = [ 21000 ];
+      allowedUDPPorts = [
+        21000
+        21010
+      ];
+    };
   };
 
   meta.maintainers = pkgs.immersed.meta.maintainers;
