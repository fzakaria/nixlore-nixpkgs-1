From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.qemu-vm-external-disk-image: fix test
Date: Thu, 26 Jun 2025 20:43:01 +0000
Message-ID: <420333.patch.73d99634924d@nixpkgs.nixlore.dev>
In-Reply-To: <420333@nixpkgs.nixlore.dev>
References: <420333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420333/commits/73d99634924d822abdd528cfb4f77f520951c422
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test uses make-disk-image.nix and uses a bootloader to boot off the
resulting disk image, which requires the NixOS config to be switchable.
---
 nixos/tests/qemu-vm-external-disk-image.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/qemu-vm-external-disk-image.nix b/nixos/tests/qemu-vm-external-disk-image.nix
index 94cbbfd88437..b01cabbadb5d 100644
--- a/nixos/tests/qemu-vm-external-disk-image.nix
+++ b/nixos/tests/qemu-vm-external-disk-image.nix
@@ -25,6 +25,8 @@ let
         "/".device = rootFsDevice;
       };
 
+      system.switch.enable = true;
+
       system.build.diskImage = import ../lib/make-disk-image.nix {
         inherit config lib pkgs;
         label = rootFslabel;
