From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.ipu6-drivers: fix build on Linux >= 6.12
Date: Thu, 26 Dec 2024 13:18:00 +0000
Message-ID: <368326.patch.51880101414a@nixpkgs.nixlore.dev>
In-Reply-To: <368326@nixpkgs.nixlore.dev>
References: <368326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368326/commits/51880101414a9fd419922b4027f325a9f7d6a480
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's been some header files being moved around, and these paches are
necessary to build on Linux >= 6.12.

Tested compilation with 6.11 and 6.12.

(cherry picked from commit 162195d35b12be323d7b7b9dbd85a9a6b966ff1a)
---
 pkgs/os-specific/linux/ipu6-drivers/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ipu6-drivers/default.nix b/pkgs/os-specific/linux/ipu6-drivers/default.nix
index 60530d356848..94635f85260d 100644
--- a/pkgs/os-specific/linux/ipu6-drivers/default.nix
+++ b/pkgs/os-specific/linux/ipu6-drivers/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   ivsc-driver,
   kernel,
 }:
@@ -17,7 +18,20 @@ stdenv.mkDerivation rec {
     hash = "sha256-xdMwINoKrdRHCPMpdZQn86ATi1dAXncMU39LLXS16mc=";
   };
 
-  patches = [ "${src}/patches/0001-v6.10-IPU6-headers-used-by-PSYS.patch" ];
+  patches = [
+    "${src}/patches/0001-v6.10-IPU6-headers-used-by-PSYS.patch"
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
