From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armTrustedFirmware: misc buildInputs and args fix
Date: Sun, 15 Jun 2025 15:47:52 +0000
Message-ID: <417005.patch.89add836022c@nixpkgs.nixlore.dev>
In-Reply-To: <417005@nixpkgs.nixlore.dev>
References: <417005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417005/commits/89add836022c19837e8c4a3dd9fd0b054354a7d6
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `openssl` package is needed only at compile time for the fip tool.
Also, the `fetchFromGitLab` arg is unused, so removing it.

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/misc/arm-trusted-firmware/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 93888011ba8a..fc8fdb068631 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchFromGitLab,
   openssl,
   pkgsCross,
   buildPackages,
@@ -68,8 +67,6 @@ let
         # https://github.com/ARM-software/arm-trusted-firmware/blob/4ec2948fe3f65dba2f19e691e702f7de2949179c/make_helpers/toolchains/rk3399-m0.mk#L21-L22
         rk3399-m0-oc = "${pkgsCross.arm-embedded.stdenv.cc.targetPrefix}objcopy";
 
-        buildInputs = [ openssl ];
-
         makeFlags = [
           "HOSTCC=$(CC_FOR_BUILD)"
           "M0_CROSS_COMPILE=${pkgsCross.arm-embedded.stdenv.cc.targetPrefix}"
