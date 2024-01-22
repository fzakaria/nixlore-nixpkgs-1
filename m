From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] nixos/tests: fix systemd-machinectl under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:18 +0000
Message-ID: <282795.patch.288ec12cf93b@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/288ec12cf93b6bc62e7d1f9a4064ee959682ff6f
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by not successfully waiting for the container to
actually set up the network, so an unsurprising failure.
---
 nixos/tests/systemd-machinectl.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index b8ed0c33e8e4..af8aefa5a356 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -69,7 +69,8 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
       # Test machinectl start
       machine.succeed("machinectl start ${containerName}");
-      machine.wait_until_succeeds("systemctl -M ${containerName} is-active default.target");
+      machine.wait_until_succeeds("systemctl -M ${containerName} start network-online.target");
+      machine.wait_until_succeeds("systemctl -M ${containerName} is-active network-online.target");
 
       # Test nss_mymachines without nscd
       machine.succeed('LD_LIBRARY_PATH="/run/current-system/sw/lib" getent -s hosts:mymachines hosts ${containerName}');
