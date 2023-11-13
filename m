From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrplay module: blacklist conflicting kernel modules
Date: Mon, 13 Nov 2023 08:21:47 +0000
Message-ID: <267173.patch.3f19ae6a7989@nixpkgs.nixlore.dev>
In-Reply-To: <267173@nixpkgs.nixlore.dev>
References: <267173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267173/commits/3f19ae6a7989585447e82968f1e186c97d71c92d
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel modules otherwise prevent access to the peripherals.

Fixes #253916.
---
 nixos/modules/services/misc/sdrplay.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/sdrplay.nix b/nixos/modules/services/misc/sdrplay.nix
index 2d5333e3885b..172f1f223c9f 100644
--- a/nixos/modules/services/misc/sdrplay.nix
+++ b/nixos/modules/services/misc/sdrplay.nix
@@ -29,7 +29,9 @@ with lib;
         RestartSec = "1s";
       };
     };
+
     services.udev.packages = [ pkgs.sdrplay ];
 
+    boot.blacklistedKernelModules = [ "sdr_msi3101" "msi001" "msi2500" ];
   };
 }
