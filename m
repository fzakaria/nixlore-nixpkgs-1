From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc: remove rogue continue
Date: Sat, 19 Apr 2025 01:25:00 +0000
Message-ID: <399915.patch.484b00be2055@nixpkgs.nixlore.dev>
In-Reply-To: <399915@nixpkgs.nixlore.dev>
References: <399915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399915/commits/484b00be2055decb393ce6dd6d95316bb4e3261d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/etc.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 9fbfda5814d5..f4fce11c3484 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -41,8 +41,6 @@ let
               if [ "$(readlink "$out/etc/$target")" != "$src" ]; then
                 echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $src"
                 ret=1
-
-                continue
               fi
             fi
 
