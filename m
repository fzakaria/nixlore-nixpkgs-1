From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: enable INTEL_HFI_THERMAL
Date: Wed, 20 Mar 2024 17:02:14 +0000
Message-ID: <297490.patch.094e452fb628@nixpkgs.nixlore.dev>
In-Reply-To: <297490@nixpkgs.nixlore.dev>
References: <297490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297490/commits/094e452fb6283e2ace1176f72308a23bda67437e
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to run the intel-lpmd daemon[1] to optimize power
management for hybrid processor platforms starting with alder lake.

[1]: https://github.com/intel/intel-lpmd
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index e19f33c7c6af..f694c0fc7438 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -109,6 +109,7 @@ let
       CHT_DC_TI_PMIC_OPREGION          = whenAtLeast "5.10" yes;
       MFD_TPS68470                     = whenBetween "5.10" "5.13" yes;
       TPS68470_PMIC_OPREGION           = whenAtLeast "5.10" yes;
+      INTEL_HFI_THERMAL                = whenAtLeast "5.17" yes;
     };
 
     external-firmware = {
