From: "Michael Franzl" <michael@franzl.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] Add regression test for libvirt NSS modules
Date: Fri, 12 Apr 2024 21:42:52 +0000
Message-ID: <303718.patch.fe0be8b942fb@nixpkgs.nixlore.dev>
In-Reply-To: <303718@nixpkgs.nixlore.dev>
References: <303718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303718/commits/fe0be8b942fbb72aa0c5d88eb132ddc9201b2a6a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a regression test for the implementation in
412543ddd83f4ee235ee32772afc19483aaf83ab which was fixed in #322022.
---
 nixos/tests/libvirtd.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/libvirtd.nix b/nixos/tests/libvirtd.nix
index df80dcc21a2e..27ffaac3e62d 100644
--- a/nixos/tests/libvirtd.nix
+++ b/nixos/tests/libvirtd.nix
@@ -20,6 +20,11 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         networking.hostId = "deadbeef"; # needed for zfs
         security.polkit.enable = true;
         environment.systemPackages = with pkgs; [ virt-manager ];
+
+        # This adds `resolve` to the `hosts` line of /etc/nsswitch.conf; NSS modules placed after it
+        # will not be consulted. Therefore this tests that the libvirtd NSS modules will be
+        # be placed early enough for name resolution to work.
+        services.resolved.enable = true;
       };
   };
 
