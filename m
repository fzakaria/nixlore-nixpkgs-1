From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] localsend: add programs.localsend.package option + misc improvements
Date: Mon, 07 Oct 2024 16:19:13 +0000
Message-ID: <347121.patch.d539adb9383e@nixpkgs.nixlore.dev>
In-Reply-To: <347121@nixpkgs.nixlore.dev>
References: <347121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347121/commits/d539adb9383e9d4a2d8d8bb80573224dff5b292b
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add programs.localsend.package (similar to other programs.* options)
- remove lib.optionals with lib.optional (only one element)
- also set UDP port, as README says to open both ports [0]

[0] https://github.com/localsend/localsend/blob/88bba52b108541615c9c73943fc53648734c091c/README.md
---
 nixos/modules/programs/localsend.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
index 47f54246a40f..18eed67ab761 100644
--- a/nixos/modules/programs/localsend.nix
+++ b/nixos/modules/programs/localsend.nix
@@ -15,11 +15,16 @@ in
     openFirewall = lib.mkEnableOption "opening the firewall port ${toString firewallPort} for receiving files" // {
       default = true;
     };
+
+    package = lib.mkPackageOption pkgs "localsend" { };
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.localsend ];
-    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ firewallPort ];
+    environment.systemPackages = [ cfg.package ];
+    networking.firewall = {
+      allowedTCPPorts = lib.optional cfg.openFirewall firewallPort;
+      allowedUDPPorts = lib.optional cfg.openFirewall firewallPort;
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ pandapip1 ];
