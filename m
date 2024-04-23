From: "tux19" <tux19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: fix passphrase retry with YubiKey and reusePassphrases
Date: Tue, 23 Apr 2024 18:51:39 +0000
Message-ID: <306351.patch.579b53901dbd@nixpkgs.nixlore.dev>
In-Reply-To: <306351@nixpkgs.nixlore.dev>
References: <306351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306351/commits/579b53901dbdd143ac4373fa1606bf105892b5e8
X-GitHub-Login: tux19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #249511 by deleting the passphrase in ramfs before the next try.
---
 nixos/modules/system/boot/luksroot.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 65190e65d9b9..9c43b897caaf 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -331,6 +331,8 @@ let
             else
                 opened=false
                 echo "Authentication failed!"
+                # ask for a different passphrase
+                rm -f /crypt-ramfs/passphrase
             fi
         done
 
