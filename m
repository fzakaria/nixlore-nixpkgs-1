From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam: increase mmap limit
Date: Thu, 12 Dec 2024 03:23:51 +0000
Message-ID: <364443.patch.5f3005af26a1@nixpkgs.nixlore.dev>
In-Reply-To: <364443@nixpkgs.nixlore.dev>
References: <364443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364443/commits/5f3005af26a1b09f8674b4038d115663e8d747c4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this in my personal config[1] for well over a year with no
negative effects that I could discern.

[1] https://github.com/Atemu/nixos-config/commit/2eba30d32b522666bfba2768aac0cb044697abcf
---
 nixos/modules/programs/steam.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index dab8425721c5..709f2b417629 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -173,6 +173,17 @@ in {
       enable = lib.mkEnableOption "protontricks, a simple wrapper for running Winetricks commands for Proton-enabled games";
       package = lib.mkPackageOption pkgs "protontricks" { };
     };
+
+    # FIXME This and probably some other config of the steam module should be a
+    # generic setting in a config.gaming module rather than steam specifically
+    increaseMMapLimit = lib.mkEnableOption ''
+      a higher limit for memory maps. Some games may require this and Proton recommends setting this.
+
+      The limit gets set to (practically) infinite as the Proton documentation recommends:
+
+      https://github.com/ValveSoftware/Proton/wiki/Requirements#increasing-the-maximum-number-of-memory-map-areas-a-process-may-have
+    ''
+    // lib.mkOption { default = true; };
   };
 
   config = lib.mkIf cfg.enable {
@@ -227,6 +238,8 @@ in {
         allowedTCPPorts = [ 27040 ]; # Data transfers
       })
     ];
+
+    boot.kernel.sysctl."vm.max_map_count" = lib.mkIf cfg.increaseMMapLimit (lib.mkDefault 2147483642);
   };
 
   meta.maintainers = lib.teams.steam.members;
