From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/qemu-guest: add virtio_iommu as available module
Date: Fri, 06 Sep 2024 13:20:17 +0000
Message-ID: <340091.patch.4eb1cc860fd5@nixpkgs.nixlore.dev>
In-Reply-To: <340091@nixpkgs.nixlore.dev>
References: <340091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340091/commits/4eb1cc860fd5d55f9f6f0660cb1a2150bff2429d
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

necessary to be available when vIOMMU is enabled on qemu, see #340086

reasoning for adding here: usabilty & improvement for downstream users
of qemu-guest profile
---
 nixos/modules/profiles/qemu-guest.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/qemu-guest.nix b/nixos/modules/profiles/qemu-guest.nix
index d1ebfd10bc99..e5b4f5bed3ed 100644
--- a/nixos/modules/profiles/qemu-guest.nix
+++ b/nixos/modules/profiles/qemu-guest.nix
@@ -10,6 +10,7 @@
     "virtio_mmio"
     "virtio_blk"
     "virtio_scsi"
+    "virtio_iommu"
     "9p"
     "9pnet_virtio"
     "virtiofs"
