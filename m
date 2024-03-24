From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: Exit if EOF detected
Date: Sun, 24 Mar 2024 10:39:21 +0000
Message-ID: <298592.patch.47177c0ec92a@nixpkgs.nixlore.dev>
In-Reply-To: <298592@nixpkgs.nixlore.dev>
References: <298592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298592/commits/47177c0ec92a6e6b73d1247f384ba6cc94a6ccfe
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 65190e65d9b9..59876dabc5f9 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -502,7 +502,11 @@ let
 
         echo -n "Passphrase for $device: "
         IFS= read -rs passphrase
+        ret=$?
         echo
+        if [ $ret -ne 0 ]; then
+          die "End of file reached. Exiting shell."
+        fi
 
         rm /crypt-ramfs/device
         echo -n "$passphrase" > /crypt-ramfs/passphrase
