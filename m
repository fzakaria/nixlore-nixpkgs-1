From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernelPackages.ivsc-driver: mark as broken on kernels >= 6.9
Date: Sat, 23 Nov 2024 08:18:35 +0000
Message-ID: <358342.patch.74b71adcb18c@nixpkgs.nixlore.dev>
In-Reply-To: <358342@nixpkgs.nixlore.dev>
References: <358342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358342/commits/74b71adcb18c9dd8db596d2ceab1575391bde6de
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0119d67e47a75b4579ae707cebeec66f34de80b)
---
 pkgs/os-specific/linux/ivsc-driver/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ivsc-driver/default.nix b/pkgs/os-specific/linux/ivsc-driver/default.nix
index d9fa513ede87..65733d99a659 100644
--- a/pkgs/os-specific/linux/ivsc-driver/default.nix
+++ b/pkgs/os-specific/linux/ivsc-driver/default.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
-    broken = kernel.kernelOlder "5.15";
+    # This module is in mainline now and upstream suggests using that
+    # with recent kernels rather than the out-of-tree module.
+    broken = kernel.kernelOlder "5.15" || kernel.kernelAtLeast "6.9";
   };
 }
