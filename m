From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/ec2: remove hack
Date: Mon, 16 Dec 2024 15:05:41 +0000
Message-ID: <365623.patch.7ab9b03f5b06@nixpkgs.nixlore.dev>
In-Reply-To: <365623@nixpkgs.nixlore.dev>
References: <365623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365623/commits/7ab9b03f5b069c2b932845d0e1a1858d0418789b
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed anymore. no idea why this was here
---
 nixos/tests/ec2.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index e80d7de02f22..c8c26be813cd 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -18,12 +18,6 @@ let
         ../modules/testing/test-instrumentation.nix
         ../modules/profiles/qemu-guest.nix
         {
-          # Hack to make the partition resizing work in QEMU.
-          boot.initrd.postDeviceCommands = mkBefore ''
-            ln -s vda /dev/xvda
-            ln -s vda1 /dev/xvda1
-          '';
-
           amazonImage.format = "qcow2";
 
           # In a NixOS test the serial console is occupied by the "backdoor"
