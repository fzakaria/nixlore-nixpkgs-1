From: "Sachi King" <nakato@nakato.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rkbin: Update license to unfreeRedistributableFirmware
Date: Wed, 07 Aug 2024 02:38:37 +0000
Message-ID: <332871.patch.29baf5ff293f@nixpkgs.nixlore.dev>
In-Reply-To: <332871@nixpkgs.nixlore.dev>
References: <332871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332871/commits/29baf5ff293f0246e4a11492d50692ff5d1f21ae
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rkbin packages the firmware required for initialisation of rockchip
SoC's.  There is a minor difference between unfreeRedistributable and
unfreeRedistributableFirmware, in that nixpkgs considers the firmware
variant "free" to allow it to be used to build images and channel
releases.

This change will allow uboot to be built and cached for rockchip devices.
---
 pkgs/by-name/rk/rkbin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
index 5579703daca0..2aad09d08bf0 100644
--- a/pkgs/by-name/rk/rkbin/package.nix
+++ b/pkgs/by-name/rk/rkbin/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Rockchip proprietary bootloader blobs";
     homepage = "https://github.com/rockchip-linux/rkbin";
-    license = licenses.unfreeRedistributable;
+    license = licenses.unfreeRedistributableFirmware;
     maintainers = with maintainers; [ thefossguy ];
     platforms = lib.platforms.all;
   };
