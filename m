From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/swap: add progress to swapfile creation
Date: Wed, 17 Jul 2024 21:37:12 +0000
Message-ID: <328030.patch.f2f8f302fdaf@nixpkgs.nixlore.dev>
In-Reply-To: <328030@nixpkgs.nixlore.dev>
References: <328030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328030/commits/f2f8f302fdaf59a90e8ab93ed910723a1f4aa236
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index 4d6ee0b17837..e945e18b1f25 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -272,7 +272,8 @@ in
                     truncate --size 0 "$DEVICE"
                     chattr +C "$DEVICE" 2>/dev/null || true
 
-                    dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size}
+                    echo "Creating swap file using dd and mkswap."
+                    dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
                     ${lib.optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
                   fi
                 ''}
