From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.grow-partition: fix test
Date: Fri, 20 Dec 2024 21:01:12 +0000
Message-ID: <366933.patch.831ccafadf3c@nixpkgs.nixlore.dev>
In-Reply-To: <366933@nixpkgs.nixlore.dev>
References: <366933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366933/commits/831ccafadf3c18be16693a1845cae150c2fc34bb
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grow-partition test uses a bootloader installed on the disk image
resulting from `make-disk-image.nix`, which requires that the nixos
config is "switchable".
---
 nixos/tests/grow-partition.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/grow-partition.nix b/nixos/tests/grow-partition.nix
index c8eef519fb5c..84ea1312a03e 100644
--- a/nixos/tests/grow-partition.nix
+++ b/nixos/tests/grow-partition.nix
@@ -32,6 +32,9 @@ let
         "/".device = rootFsDevice;
       };
 
+      # Needed for installing bootloader
+      system.switch.enable = true;
+
       system.build.diskImage = import ../lib/make-disk-image.nix {
         inherit config lib pkgs;
         label = rootFslabel;
