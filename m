From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pico-sdk: Make full SDK available. The old pico-sdk is now pico-sdk-minimal
Date: Thu, 12 Oct 2023 01:14:43 +0000
Message-ID: <260566.patch.1030856f6633@nixpkgs.nixlore.dev>
In-Reply-To: <260566@nixpkgs.nixlore.dev>
References: <260566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260566/commits/1030856f663356caf7bc14f9b644a60410904b0a
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pico-sdk/default.nix | 11 +++++++++--
 pkgs/development/tools/picotool/default.nix     |  6 +++---
 pkgs/top-level/all-packages.nix                 |  1 +
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
index cd860c3629f0..8699d2c7d1fe 100644
--- a/pkgs/development/libraries/pico-sdk/default.nix
+++ b/pkgs/development/libraries/pico-sdk/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{ lib, stdenv, fetchFromGitHub, cmake
+, minimal ? false, }:
 
 stdenv.mkDerivation rec {
   pname = "pico-sdk";
@@ -8,7 +9,11 @@ stdenv.mkDerivation rec {
     owner = "raspberrypi";
     repo = pname;
     rev = version;
-    sha256 = "sha256-JNcxd86XNNiPkvipVFR3X255boMmq+YcuJXUP4JwInU=";
+    fetchSubmodules = !minimal;
+    sha256 = if minimal then
+      "sha256-JNcxd86XNNiPkvipVFR3X255boMmq+YcuJXUP4JwInU="
+    else
+      "sha256-GY5jjJzaENL3ftuU5KpEZAmEZgyFRtLwGVg3W1e/4Ho=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -31,5 +36,7 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ muscaln ];
     platforms = platforms.unix;
+    # Only minimal on hydra: non-minimal is too big.
+    hydraPlatforms = optionals minimal platforms.unix;
   };
 }
diff --git a/pkgs/development/tools/picotool/default.nix b/pkgs/development/tools/picotool/default.nix
index 0f4300fc67ce..6306e86aecca 100644
--- a/pkgs/development/tools/picotool/default.nix
+++ b/pkgs/development/tools/picotool/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libusb1, pico-sdk }:
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libusb1, pico-sdk-minimal }:
 
 stdenv.mkDerivation rec {
   pname = "picotool";
@@ -11,9 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-OcQJeiva6X2rUyh1rJ+w4O2dWxaR7MwMfbHlnWuBVb8=";
   };
 
-  buildInputs = [ libusb1 pico-sdk ];
+  buildInputs = [ libusb1 pico-sdk-minimal ];
   nativeBuildInputs = [ cmake pkg-config ];
-  cmakeFlags = [ "-DPICO_SDK_PATH=${pico-sdk}/lib/pico-sdk" ];
+  cmakeFlags = [ "-DPICO_SDK_PATH=${pico-sdk-minimal}/lib/pico-sdk" ];
 
   meta = with lib; {
     homepage = "https://github.com/raspberrypi/picotool";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf4c27b27168..1299f5d29e7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24689,6 +24689,7 @@ with pkgs;
     physfs;
 
   pico-sdk = callPackage ../development/libraries/pico-sdk { };
+  pico-sdk-minimal = pico-sdk.override { minimal = true; };
 
   pinocchio = callPackage ../development/libraries/pinocchio { };
 
