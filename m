From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-firmware: use gcc-arm-embedded-11
Date: Fri, 27 Oct 2023 16:43:52 +0000
Message-ID: <263813.patch.31158510a0bd@nixpkgs.nixlore.dev>
In-Reply-To: <263813@nixpkgs.nixlore.dev>
References: <263813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263813/commits/31158510a0bd397d45b11e8c4b06629383c5c6b0
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

klipper-firmware currently does not define sections for exception index.
This causes build errors with `gcc-arm-embedded-12` which is the default
now. Until https://github.com/Klipper3d/klipper/pull/6331 is added we pin it
to `gcc-arm-embedded-11`.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8583b8ca62c4..34f71e994672 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5785,7 +5785,7 @@ with pkgs;
 
   klipper = callPackage ../servers/klipper { };
 
-  klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
+  klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { gcc-arm-embedded = gcc-arm-embedded-11; };
 
   klipper-flash = callPackage ../servers/klipper/klipper-flash.nix { };
 
