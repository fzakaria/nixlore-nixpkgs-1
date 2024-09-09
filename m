From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/swap: use btrfs mkswapfile if possible
Date: Mon, 09 Sep 2024 08:29:45 +0000
Message-ID: <340715.patch.6110221b4450@nixpkgs.nixlore.dev>
In-Reply-To: <340715@nixpkgs.nixlore.dev>
References: <340715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340715/commits/6110221b4450dafdcf7ffda8fcbe423b8c87044e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `btrfs filesystem mkswapfile` to speed up
the creation of swapfile under a btrfs mountpoint.
---
 nixos/modules/config/swap.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index e945e18b1f25..f9a434281f67 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -258,7 +258,7 @@ in
             wantedBy = [ "${realDevice'}.swap" ];
             before = [ "${realDevice'}.swap" "shutdown.target"];
             conflicts = [ "shutdown.target" ];
-            path = [ pkgs.util-linux pkgs.e2fsprogs ]
+            path = [ pkgs.util-linux pkgs.e2fsprogs pkgs.btrfs-progs ]
               ++ lib.optional sw.randomEncryption.enable pkgs.cryptsetup;
 
             environment.DEVICE = sw.device;
@@ -268,13 +268,19 @@ in
                 ${lib.optionalString (sw.size != null) ''
                   currentSize=$(( $(stat -c "%s" "$DEVICE" 2>/dev/null || echo 0) / 1024 / 1024 ))
                   if [[ ! -b "$DEVICE" && "${toString sw.size}" != "$currentSize" ]]; then
-                    # Disable CoW for CoW based filesystems like BTRFS.
-                    truncate --size 0 "$DEVICE"
-                    chattr +C "$DEVICE" 2>/dev/null || true
-
-                    echo "Creating swap file using dd and mkswap."
-                    dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
-                    ${lib.optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
+                    if [[ $(stat -f -c %T $(dirname "${sw.device}")) == "btrfs" ]]; then
+                      # Use btrfs mkswapfile to speed up the creation of swapfile.
+                      rm -f "${sw.device}"
+                      btrfs filesystem mkswapfile --size "${toString sw.size}M" --uuid clear "${sw.device}"
+                    else
+                      # Disable CoW for CoW based filesystems like BTRFS.
+                      truncate --size 0 "$DEVICE"
+                      chattr +C "$DEVICE" 2>/dev/null || true
+
+                      echo "Creating swap file using dd and mkswap."
+                      dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
+                      ${lib.optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
+                    fi
                   fi
                 ''}
                 ${lib.optionalString sw.randomEncryption.enable ''
