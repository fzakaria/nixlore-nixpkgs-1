From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/47] nixos/system.activation.no-clone: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:52 +0000
Message-ID: <369234.patch.1feb3bf6c456@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/1feb3bf6c4565bce232312214447ce12b82e8bd2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/no-clone.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/activation/no-clone.nix b/nixos/modules/system/activation/no-clone.nix
index d1ecc37b2ba0..137417069b38 100644
--- a/nixos/modules/system/activation/no-clone.nix
+++ b/nixos/modules/system/activation/no-clone.nix
@@ -1,9 +1,6 @@
 { lib, ... }:
-
-with lib;
-
 {
-  boot.loader.grub.device = mkOverride 0 "nodev";
-  specialisation = mkOverride 0 { };
-  isSpecialisation = mkOverride 0 true;
+  boot.loader.grub.device = lib.mkOverride 0 "nodev";
+  specialisation = lib.mkOverride 0 { };
+  isSpecialisation = lib.mkOverride 0 true;
 }
