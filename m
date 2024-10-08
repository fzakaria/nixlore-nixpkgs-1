From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/network-interfaces-systemd: improve default ethernet network matching
Date: Tue, 08 Oct 2024 13:42:27 +0000
Message-ID: <347283.patch.24597e9460e8@nixpkgs.nixlore.dev>
In-Reply-To: <347283@nixpkgs.nixlore.dev>
References: <347283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347283/commits/24597e9460e8c9dda666b20843e54f3c44d5007e
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reliably match physical ethernet interfaces by using `Kind=!*` with `Type=ether`.
This will exclude veth interfaces, which have `Kind=veth`.
---
 .../tasks/network-interfaces-systemd.nix      | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index c1241d11de87..0f85c69428ca 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -45,25 +45,14 @@ let
 
   genericDhcpNetworks = initrd: mkIf cfg.useDHCP {
     networks."99-ethernet-default-dhcp" = {
-      # We want to match physical ethernet interfaces as commonly
-      # found on laptops, desktops and servers, to provide an
-      # "out-of-the-box" setup that works for common cases.  This
-      # heuristic isn't perfect (it could match interfaces with
-      # custom names that _happen_ to start with en or eth), but
-      # should be good enough to make the common case easy and can
-      # be overridden on a case-by-case basis using
-      # higher-priority networks or by disabling useDHCP.
-
-      # Type=ether matches veth interfaces as well, and this is
-      # more likely to result in interfaces being configured to
-      # use DHCP when they shouldn't.
-
-      matchConfig.Name = ["en*" "eth*"];
+      matchConfig = {
+        Type = "ether";
+        Kind = "!*"; # physical interfaces have no kind
+      };
       DHCP = "yes";
       networkConfig.IPv6PrivacyExtensions = "kernel";
     };
     networks."99-wireless-client-dhcp" = {
-      # Like above, but this is much more likely to be correct.
       matchConfig.WLANInterfaceType = "station";
       DHCP = "yes";
       networkConfig.IPv6PrivacyExtensions = "kernel";
