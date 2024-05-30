From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nat: Add hairpin functionality for dmz host
Date: Thu, 30 May 2024 19:58:55 +0000
Message-ID: <315974.patch.873e8eb0cb7e@nixpkgs.nixlore.dev>
In-Reply-To: <315974@nixpkgs.nixlore.dev>
References: <315974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315974/commits/873e8eb0cb7e1e337428b4548f51a562f4f88324
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also implement dnat from internal interfaces to the DMZ host if set.
This aligns more with user expectations.

The nftables trick with `fib` is copied from https://serverfault.com/a/1144851.
The iptables trick with `--dst-type LOCAL` is copied from https://superuser.com/a/1075713.
---
 nixos/modules/services/networking/nat-iptables.nix | 5 +++++
 nixos/modules/services/networking/nat-nftables.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
index 16cd8c4686b5..4fbb834e2a03 100644
--- a/nixos/modules/services/networking/nat-iptables.nix
+++ b/nixos/modules/services/networking/nat-iptables.nix
@@ -175,6 +175,11 @@ let
       iptables -w -t nat -A nixos-nat-pre \
         -i ${toString cfg.externalInterface} -j DNAT \
         --to-destination ${cfg.dmzHost}
+      ${concatMapStrings (internalInterface: ''
+        iptables -w -t nat -A nixos-nat-pre \
+          -i ${toString internalInterface} -m addrtype --dst-type LOCAL \
+          -j DNAT --to-destination ${cfg.dmzHost}
+      '') cfg.internalInterfaces}
     ''}
 
     ${cfg.extraCommands}
diff --git a/nixos/modules/services/networking/nat-nftables.nix b/nixos/modules/services/networking/nat-nftables.nix
index 891559071c9e..55875850ecf1 100644
--- a/nixos/modules/services/networking/nat-nftables.nix
+++ b/nixos/modules/services/networking/nat-nftables.nix
@@ -88,6 +88,7 @@ let
 
         ${optionalString (dmzHost != null) ''
           iifname "${cfg.externalInterface}" dnat ${dmzHost} comment "dmz"
+          iifname { ${ifaceSet} } fib daddr type local dnat ${dmzHost} comment "dmz from other hosts behind NAT"
         ''}
       }
 
