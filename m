From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-repart: increase disk size
Date: Sat, 24 Feb 2024 20:28:12 +0000
Message-ID: <291226.patch.da7959c3157e@nixpkgs.nixlore.dev>
In-Reply-To: <291226@nixpkgs.nixlore.dev>
References: <291226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291226/commits/da7959c3157eec3caae0ac1bd8e1993db926efc4
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous disk size was too small to accomodate a working ext4
rootfs.
---
 nixos/tests/systemd-repart.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
index 3914d5b32397..e01f715d02e0 100644
--- a/nixos/tests/systemd-repart.nix
+++ b/nixos/tests/systemd-repart.nix
@@ -26,7 +26,7 @@ let
       "-f",
       "raw",
       tmp_disk_image.name,
-      "+32M",
+      "+64M",
     ])
 
     # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
