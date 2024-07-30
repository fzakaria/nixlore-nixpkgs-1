From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] system/kernel.nix: toplevel: add dtb link
Date: Tue, 30 Jul 2024 03:02:17 +0000
Message-ID: <331003.patch.29506a30ecf0@nixpkgs.nixlore.dev>
In-Reply-To: <331003@nixpkgs.nixlore.dev>
References: <331003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331003/commits/29506a30ecf0083321810574e23052439cb33790
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 4854119b2538..363f237880cc 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -353,6 +353,14 @@ in
             ln -s ${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets $out
 
             ln -s ${config.hardware.firmware}/lib/firmware $out/firmware
+
+            ${lib.optionalString (
+              config.hardware.deviceTree.enable
+              && config.hardware.deviceTree.package != null
+              && config.hardware.deviceTree.name != null)
+             # "ln -s ${config.boot.kernelPackages.package}/dtbs/${config.hardware.deviceTree.name} $out/dtb"
+             "ln -s ${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name} $out/dtb"
+            }
           '';
 
         # Implement consoleLogLevel both in early boot and using sysctl
