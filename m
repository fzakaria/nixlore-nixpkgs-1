From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add localNetworkGameTransfers.openFirewall option
Date: Sat, 03 Feb 2024 20:11:47 +0000
Message-ID: <285627.rc1477121437@nixpkgs.nixlore.dev>
In-Reply-To: <285627.patch.877179c89d41@nixpkgs.nixlore.dev>
References: <285627@nixpkgs.nixlore.dev> <285627.patch.877179c89d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285627#discussion_r1477121437
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -148,6 +156,11 @@ in {
>          allowedTCPPorts = [ 27015 ]; # SRCDS Rcon port
>          allowedUDPPorts = [ 27015 ]; # Gameplay traffic
>        })
> +

The [steam local network game transfers docs](https://help.steampowered.com/en/faqs/view/46BD-6BA8-B012-CE43) say that 27031-27036 is required for LAN discovery. It might only be using 27036 right now, but it would probably be best to stick with what steam recommends.

Since this overlaps with the LAN discovery used for remote play, I think it'd make sense just to separate it into a different `mkIf` block:

```diff
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -66,6 +66,14 @@ in {
       '';
     };
 
+    localNetworkTransfers.openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Open ports in the firewall for Steam Local Network Game Transfers.
+      '';
+    };
+
     remotePlay.openFirewall = mkOption {
       type = types.bool;
       default = false;
@@ -139,8 +147,16 @@ in {
     ] ++ lib.optional cfg.gamescopeSession.enable steam-gamescope;
 
     networking.firewall = lib.mkMerge [
+      (mkIf cfg.localNetworkTransfers.openFirewall {
+        allowedTCPPorts = [ 27040 ];
+      })
+
       (mkIf cfg.remotePlay.openFirewall {
         allowedTCPPorts = [ 27036 ];
+      })
+
+      (mkIf (cfg.localNetworkTransfers.openFirewall || cfg.remotePlay.openFirewall) {
+        # LAN client discovery
         allowedUDPPortRanges = [ { from = 27031; to = 27036; } ];
       })
```
