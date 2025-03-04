From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armTrustedFirmware: specify CC and LD explicitly
Date: Tue, 04 Mar 2025 08:00:02 +0000
Message-ID: <386941.patch.12a83c209e67@nixpkgs.nixlore.dev>
In-Reply-To: <386941@nixpkgs.nixlore.dev>
References: <386941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386941/commits/12a83c209e67c81bad6892113d38c3a53053e5f0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes native builds, does not break cross.

Also remove the now-unnecessary autodetection hacks,
also also remove enableParallelBuilding = false.
---
 pkgs/misc/arm-trusted-firmware/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 6825468cab0b..25420dd0bf6c 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -65,10 +65,6 @@ let
         # https://github.com/ARM-software/arm-trusted-firmware/blob/4ec2948fe3f65dba2f19e691e702f7de2949179c/make_helpers/toolchains/rk3399-m0.mk#L21-L22
         rk3399-m0-oc = "${pkgsCross.arm-embedded.stdenv.cc.targetPrefix}objcopy";
 
-        # Some platforms like sun50i_a64 have ENABLE_LTO := 1, which requires $(ARCH)-ld/cc-id == "gnu-gcc"
-        aarch64-cc-id = "gnu-gcc";
-        aarch64-ld-id = "gnu-gcc";
-
         buildInputs = [ openssl ];
 
         makeFlags =
@@ -77,6 +73,8 @@ let
             "M0_CROSS_COMPILE=${pkgsCross.arm-embedded.stdenv.cc.targetPrefix}"
             "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
             # Make the new toolchain guessing (from 2.11+) happy
+            "CC=${stdenv.cc.targetPrefix}cc"
+            "LD=${stdenv.cc.targetPrefix}cc"
             "AS=${stdenv.cc.targetPrefix}cc"
             "OC=${stdenv.cc.targetPrefix}objcopy"
             "OD=${stdenv.cc.targetPrefix}objdump"
@@ -98,9 +96,6 @@ let
         hardeningDisable = [ "all" ];
         dontStrip = true;
 
-        # Fatal error: can't create build/sun50iw1p1/release/bl31/sunxi_clocks.o: No such file or directory
-        enableParallelBuilding = false;
-
         meta =
           with lib;
           {
