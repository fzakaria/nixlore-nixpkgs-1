From: "Michael Franzl" <michael@franzl.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add regression test for libvirt NSS modules
Date: Mon, 01 Jul 2024 05:53:53 +0000
Message-ID: <323728.patch.90bb205387b4@nixpkgs.nixlore.dev>
In-Reply-To: <323728@nixpkgs.nixlore.dev>
References: <323728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323728/commits/90bb205387b4fbe83a5fedd385394f0af785628e
X-GitHub-Login: michaelfranzl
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
 
