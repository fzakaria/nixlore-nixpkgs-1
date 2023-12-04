From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/aerospike: use NixOS option instead of custom script
Date: Mon, 04 Dec 2023 21:26:14 +0000
Message-ID: <272133.patch.dec7a368c61b@nixpkgs.nixlore.dev>
In-Reply-To: <272133@nixpkgs.nixlore.dev>
References: <272133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272133/commits/dec7a368c61b669d1b1a7f7b68d1ad8a8184216c
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2c5abd89c7e917acde9077fc4d12596e35b73e17 setting this option no longer has any downsides compared to what was previously used.
---
 nixos/modules/services/databases/aerospike.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
index 48a0f6a5a945..4b0c59d4cf07 100644
--- a/nixos/modules/services/databases/aerospike.nix
+++ b/nixos/modules/services/databases/aerospike.nix
@@ -123,6 +123,7 @@ in
       };
 
       boot.kernel.sysctl = {
+        "net.core.rmem_max" = mkDefault 15728640;
         "net.core.wmem_max" = mkDefault 5242880;
       };
 
@@ -135,10 +136,6 @@ in
           echo "kernel.shmmax too low, setting to 1GB"
           ${pkgs.procps}/bin/sysctl -w kernel.shmmax=1073741824
         fi
-        if [ $(echo "$(cat /proc/sys/net/core/rmem_max) < 15728640" | ${pkgs.bc}/bin/bc) == "1" ]; then
-          echo "increasing socket buffer limit (/proc/sys/net/core/rmem_max): $(cat /proc/sys/net/core/rmem_max) -> 15728640"
-          echo 15728640 > /proc/sys/net/core/rmem_max
-        fi
         install -d -m0700 -o ${serviceConfig.User} -g ${serviceConfig.Group} "${cfg.workDir}"
         install -d -m0700 -o ${serviceConfig.User} -g ${serviceConfig.Group} "${cfg.workDir}/smd"
         install -d -m0700 -o ${serviceConfig.User} -g ${serviceConfig.Group} "${cfg.workDir}/udf"
