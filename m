From: "Kek5chen" <52585984+Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot.growPartition: fix unit crashing for encrypted devices
Date: Mon, 14 Apr 2025 18:30:24 +0000
Message-ID: <398635.patch.55257a25100b@nixpkgs.nixlore.dev>
In-Reply-To: <398635@nixpkgs.nixlore.dev>
References: <398635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398635/commits/55257a25100b9a8a184e95c74135f313cc34ddd2
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/grow-partition.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/grow-partition.nix b/nixos/modules/system/boot/grow-partition.nix
index 1910ff52eac8..0e6f714f4569 100644
--- a/nixos/modules/system/boot/grow-partition.nix
+++ b/nixos/modules/system/boot/grow-partition.nix
@@ -39,6 +39,10 @@ with lib;
       script = ''
         rootDevice="${config.fileSystems."/".device}"
         rootDevice="$(readlink -f "$rootDevice")"
+        if [[ "$rootDevice" == /dev/dm-* ]]; then
+          echo "Skipping growpart for device mapper device: $rootDevice" >&2
+          exit 0
+        fi
         parentDevice="$rootDevice"
         while [ "''${parentDevice%[0-9]}" != "''${parentDevice}" ]; do
           parentDevice="''${parentDevice%[0-9]}";
