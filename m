From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] localsend: add programs.localsend.port option
Date: Mon, 07 Oct 2024 16:19:14 +0000
Message-ID: <347121.patch.027c4df2cb7f@nixpkgs.nixlore.dev>
In-Reply-To: <347121@nixpkgs.nixlore.dev>
References: <347121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347121/commits/027c4df2cb7f2919ea2165440745eb2d20b081dc
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if not exposed or documented yet as configuration option, the code allows
to configure the port [0]. Therefore, it makes sense to provide a dedicated
configuration option.

https://github.com/localsend/localsend/blob/88bba52b108541615c9c73943fc53648734c091c/app/lib/provider/network/server/server_provider.dart#L83
---
 nixos/modules/programs/localsend.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
index 18eed67ab761..429239fa95a5 100644
--- a/nixos/modules/programs/localsend.nix
+++ b/nixos/modules/programs/localsend.nix
@@ -6,24 +6,31 @@
 }:
 let
   cfg = config.programs.localsend;
-  firewallPort = 53317;
 in
 {
   options.programs.localsend = {
     enable = lib.mkEnableOption "localsend, an open source cross-platform alternative to AirDrop";
 
-    openFirewall = lib.mkEnableOption "opening the firewall port ${toString firewallPort} for receiving files" // {
+    openFirewall = lib.mkEnableOption "opening the firewall port for receiving files" // {
       default = true;
     };
 
     package = lib.mkPackageOption pkgs "localsend" { };
+
+    # Note that as of version v1.15 (October 2024), the port can not be
+    # changed. However, this may change in the future.
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 53317;
+      description = "TCP and UDP port used in receive mode for incoming traffic";
+    };
   };
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     networking.firewall = {
-      allowedTCPPorts = lib.optional cfg.openFirewall firewallPort;
-      allowedUDPPorts = lib.optional cfg.openFirewall firewallPort;
+      allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
+      allowedUDPPorts = lib.optional cfg.openFirewall cfg.port;
     };
   };
 
