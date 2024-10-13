From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Disable building docs in sandbox
Date: Sun, 13 Oct 2024 16:16:57 +0000
Message-ID: <348301.patch.773eb641018e@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/773eb641018ea95dfd36e2e98ea2de32cd4293e2
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index 533b98bdf24d..5244a43bb457 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -23,9 +23,8 @@ in
     enable = mkEnableOption "usbip server";
     kernelPackage = mkOption {
       type = types.package;
-      default = pkgs.linuxPackages_latest.usbip;
+      default = config.boot.kernelPackages.usbip;
       description = "The kernel module package to install.";
-      example = config.boot.kernelPackages.usbip;
     };
     devices = mkOption {
       type = types.listOf device;
@@ -97,4 +96,5 @@ in
       };
   };
   meta.maintainers = with maintainers; [ cbingman ];
+  meta.buildDocsInSandbox = false
 }
