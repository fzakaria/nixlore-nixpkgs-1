From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] armTrustedFirmware: use crossStdenv instead of pkgsCross
Date: Fri, 23 May 2025 06:53:04 +0000
Message-ID: <410056.patch.f561a2620976@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/f561a2620976a9bbd0c8c89e68120a3a56631a52
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/arm-trusted-firmware/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 743e429c0051..364612a4e117 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchFromGitLab,
   openssl,
-  pkgsCross,
+  crossStdenv,
   buildPackages,
 
   # Warning: this blob (hdcp.bin) runs on the main CPU (not the GPU) at
@@ -60,17 +60,17 @@ let
         depsBuildBuild = [ buildPackages.stdenv.cc ];
 
         # For Cortex-M0 firmware in RK3399
-        nativeBuildInputs = [ pkgsCross.arm-embedded.stdenv.cc ];
+        nativeBuildInputs = [ crossStdenv.libc.newlib.configs.arm-none-eabi.cc ];
         # Make the new toolchain guessing (from 2.11+) happy
         # https://github.com/ARM-software/arm-trusted-firmware/blob/4ec2948fe3f65dba2f19e691e702f7de2949179c/make_helpers/toolchains/rk3399-m0.mk#L21-L22
-        rk3399-m0-oc = "${pkgsCross.arm-embedded.stdenv.cc.targetPrefix}objcopy";
+        rk3399-m0-oc = "${crossStdenv.libc.newlib.configs.arm-none-eabi.cc.targetPrefix}objcopy";
 
         buildInputs = [ openssl ];
 
         makeFlags =
           [
             "HOSTCC=$(CC_FOR_BUILD)"
-            "M0_CROSS_COMPILE=${pkgsCross.arm-embedded.stdenv.cc.targetPrefix}"
+            "M0_CROSS_COMPILE=${crossStdenv.libc.newlib.configs.arm-none-eabi.cc.targetPrefix}"
             "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
             # Make the new toolchain guessing (from 2.11+) happy
             "CC=${stdenv.cc.targetPrefix}cc"
