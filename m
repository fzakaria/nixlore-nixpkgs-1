From: "Sachi King" <nakato@nakato.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ArmTrustedFirmwareRK3588: Don't include unused HDCP blob
Date: Fri, 09 Aug 2024 00:15:46 +0000
Message-ID: <333326.patch.42903be7da6a@nixpkgs.nixlore.dev>
In-Reply-To: <333326@nixpkgs.nixlore.dev>
References: <333326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333326/commits/42903be7da6a9043aea0e73df8ff97a5bee7ed5e
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The HDCP blob is only for the RK3399, so it is not needed on RK3588.
The blob being present during build pollutes the license with
"UnfreeRedistributable" unnecessary as it is not contained in the
output.

The SHA256 hash bl31.elf with HDCP.bin available and unavailable in the
build tree are identical.

cf1c4e4e8c6803a1e8185af8b45318729167cee0336c105f19037edfb9b2d956 removed/bl31.elf
cf1c4e4e8c6803a1e8185af8b45318729167cee0336c105f19037edfb9b2d956 available/bl31.elf
---
 pkgs/misc/arm-trusted-firmware/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 28fffb24bcf3..f9d107f12ffa 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -156,7 +156,6 @@ in {
     platform = "rk3588";
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = [ "build/${platform}/release/bl31/bl31.elf"];
-    platformCanUseHDCPBlob = true;
 
     # TODO: remove this once the following get merged:
     # 1: https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/21840
