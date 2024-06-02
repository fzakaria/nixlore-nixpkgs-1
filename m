From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.systems.riscv-multiplatform: drop linux-kernel.extraConfig
Date: Sun, 02 Jun 2024 19:34:55 +0000
Message-ID: <316724.patch.50a6be5f8b0d@nixpkgs.nixlore.dev>
In-Reply-To: <316724@nixpkgs.nixlore.dev>
References: <316724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316724/commits/50a6be5f8b0d316f44d9a10282cc10be1d6fa977
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SERIAL_OF_PLATFORM has been y in riscv defconfig since 2018

Reference: https://github.com/torvalds/linux/commit/33c57c0d3c67f51f491a9d27108f7e97adc03d96
---
 lib/systems/platforms.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index c8951534ae90..403ffc028f0b 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -538,9 +538,6 @@ rec {
       preferBuiltin = true;
       baseConfig = "defconfig";
       DTB = true;
-      extraConfig = ''
-        SERIAL_OF_PLATFORM y
-      '';
     };
   };
 
