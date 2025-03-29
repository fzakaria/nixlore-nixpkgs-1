From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] networkd: Always use [Address] section.
Date: Sat, 29 Mar 2025 21:37:10 +0000
Message-ID: <394437.patch.cb604e014f8e@nixpkgs.nixlore.dev>
In-Reply-To: <394437@nixpkgs.nixlore.dev>
References: <394437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394437/commits/cb604e014f8e78056e552205ae16397e36748f2d
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to add further address options.

In networkd, the following are equivalent:

    Address=1.2.3.4

and

    [Address]
    Address=1.2.3.4
---
 nixos/modules/tasks/network-interfaces-systemd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index ed903bf9994a..8413983ae83c 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -94,7 +94,9 @@ let
             if i.useDHCP != null then i.useDHCP else (config.networking.useDHCP && i.ipv4.addresses == [ ])
           )
         );
-        address = forEach (interfaceIps i) (ip: "${ip.address}/${toString ip.prefixLength}");
+        addresses = forEach (interfaceIps i) (ip: {
+          Address = "${ip.address}/${toString ip.prefixLength}";
+        });
         routes = forEach (interfaceRoutes i) (
           route:
           mkMerge [
