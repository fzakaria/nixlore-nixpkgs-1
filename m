From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/localsend: add package option
Date: Fri, 09 Aug 2024 15:53:36 +0000
Message-ID: <333485.patch.9ac4777d98d0@nixpkgs.nixlore.dev>
In-Reply-To: <333485@nixpkgs.nixlore.dev>
References: <333485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333485/commits/9ac4777d98d04fc2cc0604a0fc04830c3be431b9
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/localsend.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
index 47f54246a40f..14005c983a1a 100644
--- a/nixos/modules/programs/localsend.nix
+++ b/nixos/modules/programs/localsend.nix
@@ -12,13 +12,17 @@ in
   options.programs.localsend = {
     enable = lib.mkEnableOption "localsend, an open source cross-platform alternative to AirDrop";
 
-    openFirewall = lib.mkEnableOption "opening the firewall port ${toString firewallPort} for receiving files" // {
-      default = true;
-    };
+    package = lib.mkPackageOption pkgs "localsend" { };
+
+    openFirewall =
+      lib.mkEnableOption "opening the firewall port ${toString firewallPort} for receiving files"
+      // {
+        default = true;
+      };
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.localsend ];
+    environment.systemPackages = [ cfg.package ];
     networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ firewallPort ];
   };
 
