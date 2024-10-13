From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Revert to latest linuxPackage
Date: Sun, 13 Oct 2024 16:16:59 +0000
Message-ID: <348301.patch.faf817b82d86@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/faf817b82d8665d9a0b24f8c1bc2cf42799e4b9f
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index 3a727b5875d3..c0a7c4c4fa90 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -23,8 +23,9 @@ in
     enable = mkEnableOption "usbip server";
     kernelPackage = mkOption {
       type = types.package;
-      default = config.boot.kernelPackages.usbip;
+      default = pkgs.linuxPackages_latest.usbip;
       description = "The kernel module package to install.";
+      example = config.boot.kernelPackages.usbip;
     };
     devices = mkOption {
       type = types.listOf device;
