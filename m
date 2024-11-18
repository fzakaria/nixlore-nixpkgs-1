From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.ipu6-drivers: fix build on Linux >= 6.12
Date: Mon, 18 Nov 2024 18:39:30 +0000
Message-ID: <357050.patch.162195d35b12@nixpkgs.nixlore.dev>
In-Reply-To: <357050@nixpkgs.nixlore.dev>
References: <357050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357050/commits/162195d35b12be323d7b7b9dbd85a9a6b966ff1a
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's been some header files being moved around, and these paches are
necessary to build on Linux >= 6.12.

Tested compilation with 6.11 and 6.12.
---
 pkgs/os-specific/linux/ipu6-drivers/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ipu6-drivers/default.nix b/pkgs/os-specific/linux/ipu6-drivers/default.nix
index d6aafa53a52f..c6453fcc2a67 100644
--- a/pkgs/os-specific/linux/ipu6-drivers/default.nix
+++ b/pkgs/os-specific/linux/ipu6-drivers/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , ivsc-driver
 , kernel
 }:
@@ -16,7 +17,21 @@ stdenv.mkDerivation rec {
     hash = "sha256-xdMwINoKrdRHCPMpdZQn86ATi1dAXncMU39LLXS16mc=";
   };
 
-  patches = [ "${src}/patches/0001-v6.10-IPU6-headers-used-by-PSYS.patch" ];
+  patches = [
+    "${src}/patches/0001-v6.10-IPU6-headers-used-by-PSYS.patch"
+
+
+    # Fix compilation with kernels >= 6.12
+    # https://github.com/intel/ipu6-drivers/pull/283
+    (fetchpatch {
+      url = "https://github.com/intel/ipu6-drivers/pull/283/commits/391832777148e8e59ebf08e5d04f87dc8f3cef5b.patch";
+      hash = "sha256-oC7wn4jrHNtvsgouq7F+ufIE02pJcm42ZmgU2TrAvjA=";
+    })
+    (fetchpatch {
+      url = "https://github.com/intel/ipu6-drivers/pull/283/commits/5379758bcb21be56b600817edf989dcc2c1775cf.patch";
+      hash = "sha256-9nOm0ffSNoyVV1y4J6RKBVRVYRxrEPOnggFXGIExLxs=";
+    })
+  ];
 
   postPatch = ''
     cp --no-preserve=mode --recursive --verbose \
