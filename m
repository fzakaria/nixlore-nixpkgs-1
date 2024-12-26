From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.ipu6-drivers: unstable-2024-10-10 -> unstable-2024-11-19
Date: Thu, 26 Dec 2024 13:18:01 +0000
Message-ID: <368326.patch.43398261540b@nixpkgs.nixlore.dev>
In-Reply-To: <368326@nixpkgs.nixlore.dev>
References: <368326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368326/commits/43398261540b2bf7070423e8202b43ed98e05475
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/intel/ipu6-drivers/pull/283 got merged, so we just
can update the snapshot we're pointing to.

(cherry picked from commit 029a990d27d18274414c202925972b53065af9a7)
---
 .../os-specific/linux/ipu6-drivers/default.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/linux/ipu6-drivers/default.nix b/pkgs/os-specific/linux/ipu6-drivers/default.nix
index 94635f85260d..d3e37f5a5bd4 100644
--- a/pkgs/os-specific/linux/ipu6-drivers/default.nix
+++ b/pkgs/os-specific/linux/ipu6-drivers/default.nix
@@ -2,35 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   ivsc-driver,
   kernel,
 }:
 
 stdenv.mkDerivation rec {
   pname = "ipu6-drivers";
-  version = "unstable-2024-10-10";
+  version = "unstable-2024-11-19";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "ipu6-drivers";
-    rev = "118952d49ec598f56add50d93fa7bc3ac4a05643";
-    hash = "sha256-xdMwINoKrdRHCPMpdZQn86ATi1dAXncMU39LLXS16mc=";
+    rev = "0ad4988248d7e9382498a0b47fc78bb990b29a58";
+    hash = "sha256-UFvwuoAzwk1k4YiUK+4EeMKeTx9nVvBgBN5JKAfqZkQ=";
   };
 
   patches = [
     "${src}/patches/0001-v6.10-IPU6-headers-used-by-PSYS.patch"
-
-    # Fix compilation with kernels >= 6.12
-    # https://github.com/intel/ipu6-drivers/pull/283
-    (fetchpatch {
-      url = "https://github.com/intel/ipu6-drivers/pull/283/commits/391832777148e8e59ebf08e5d04f87dc8f3cef5b.patch";
-      hash = "sha256-oC7wn4jrHNtvsgouq7F+ufIE02pJcm42ZmgU2TrAvjA=";
-    })
-    (fetchpatch {
-      url = "https://github.com/intel/ipu6-drivers/pull/283/commits/5379758bcb21be56b600817edf989dcc2c1775cf.patch";
-      hash = "sha256-9nOm0ffSNoyVV1y4J6RKBVRVYRxrEPOnggFXGIExLxs=";
-    })
   ];
 
   postPatch = ''
