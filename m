From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualisation/qemu-vm: allow passing diskSize...
Date: Fri, 18 Oct 2024 20:16:21 +0000
Message-ID: <349624.patch.ee036b1f752d@nixpkgs.nixlore.dev>
In-Reply-To: <349624@nixpkgs.nixlore.dev>
References: <349624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349624/commits/ee036b1f752da879a2d3fc6b54423ac6f73d663d
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

..even if cfg.useBootLoader is true and a system image
is used as a backing image. After resizing the partitions
and root file system, this allows us us to respect cfg.diskSize
just as without cfg.useBootLoader.
---
 nixos/modules/virtualisation/qemu-vm.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 02f653922c34..0440b082153c 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -145,13 +145,12 @@ let
               # Create a writable qcow2 image using the systemImage as a backing
               # image.
 
-              # CoW prevent size to be attributed to an image.
-              # FIXME: raise this issue to upstream.
               ${qemu}/bin/qemu-img create \
                 -f qcow2 \
                 -b ${systemImage}/nixos.qcow2 \
                 -F qcow2 \
-                "$NIX_DISK_IMAGE"
+                "$NIX_DISK_IMAGE" \
+                "${toString cfg.diskSize}M"
             ''
           else if cfg.useDefaultFilesystems then
             ''
