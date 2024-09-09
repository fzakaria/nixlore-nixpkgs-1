From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/swap: fix editorconfig
Date: Mon, 09 Sep 2024 06:54:18 +0000
Message-ID: <340699.patch.d1274e22ea23@nixpkgs.nixlore.dev>
In-Reply-To: <340699@nixpkgs.nixlore.dev>
References: <340699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340699/commits/d1274e22ea23f222a67c764f4db53636653d1a2a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index a04d254f6d02..e56bc5d9fc57 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -268,8 +268,8 @@ in
                 ${lib.optionalString (sw.size != null) ''
                   currentSize=$(( $(stat -c "%s" "$DEVICE" 2>/dev/null || echo 0) / 1024 / 1024 ))
                   if [[ ! -b "$DEVICE" && "${toString sw.size}" != "$currentSize" ]]; then
-                    if [[  $(stat -f -c %T $(dirname "${sw.device}")) == "btrfs" ]]; then
-                      # Use btrfs mkswapfile to speed up the creation of swapfile. 
+                    if [[ $(stat -f -c %T $(dirname "${sw.device}")) == "btrfs" ]]; then
+                      # Use btrfs mkswapfile to speed up the creation of swapfile.
                       rm -f "${sw.device}"
                       btrfs filesystem mkswapfile --size "${toString sw.size}M" --uuid clear "${sw.device}"
                     else
