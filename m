From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/network-interfaces: disable useDHCP by default
Date: Thu, 08 Feb 2024 01:22:20 +0000
Message-ID: <287105.patch.d56cce9928e0@nixpkgs.nixlore.dev>
In-Reply-To: <287105@nixpkgs.nixlore.dev>
References: <287105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105/commits/d56cce9928e0a0c85b3049a516e1da39e343bce3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New installs ship with networkd profiles for DHCP/RA, which is preferred
to this option.
---
 nixos/modules/tasks/network-interfaces.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 7e3e24c727b2..4612e51135ec 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1296,7 +1296,7 @@ in
 
     networking.useDHCP = mkOption {
       type = types.bool;
-      default = true;
+      default = false;
       description = ''
         Whether to use DHCP to obtain an IP address and other
         configuration for all network interfaces that do not have any manually
