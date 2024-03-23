From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkbin: add passthru for BL31 on RK3588 platform
Date: Sat, 23 Mar 2024 22:08:17 +0000
Message-ID: <298467.patch.4cec4eedd5c4@nixpkgs.nixlore.dev>
In-Reply-To: <298467@nixpkgs.nixlore.dev>
References: <298467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298467/commits/4cec4eedd5c4ed8a3d7a38d004da35a2a8d6d51d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A passthru TPL_* attribute exists for both RK3568 and RK3588 platforms,
but for BL31 we only had RK3568, so let's add one for RK3588 as well.
---
 pkgs/by-name/rk/rkbin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
index 9ccff94a4e4b..8ad5cccf4106 100644
--- a/pkgs/by-name/rk/rkbin/package.nix
+++ b/pkgs/by-name/rk/rkbin/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation {
 
   passthru = {
     BL31_RK3568 = "${rkbin}/bin/rk35/rk3568_bl31_v1.44.elf";
+    BL31_RK3588 = "${rkbin}/bin/rk35/rk3588_bl31_v1.45.elf";
     TPL_RK3568 = "${rkbin}/bin/rk35/rk3568_ddr_1056MHz_v1.21.bin";
     TPL_RK3588 = "${rkbin}/bin/rk35/rk3588_ddr_lp4_2112MHz_lp5_2400MHz_v1.16.bin";
   };
