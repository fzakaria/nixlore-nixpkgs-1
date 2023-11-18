From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openpam: 20170430 -> 20230627
Date: Sat, 18 Nov 2023 13:35:26 +0000
Message-ID: <268308.patch.33733a79c604@nixpkgs.nixlore.dev>
In-Reply-To: <268308@nixpkgs.nixlore.dev>
References: <268308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268308/commits/33733a79c604b250a65a0ad13f370d6a69e0c7a4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openpam/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/openpam/default.nix b/pkgs/development/libraries/openpam/default.nix
index 3d1cff05a085..1476daedaf84 100644
--- a/pkgs/development/libraries/openpam/default.nix
+++ b/pkgs/development/libraries/openpam/default.nix
@@ -1,14 +1,16 @@
-{ stdenv, fetchurl, lib }:
+{ lib, stdenv, fetchurl, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "openpam";
-  version = "20170430";
+  version = "20230627";
 
   src = fetchurl {
-    url = "mirror://sourceforge/openpam/openpam/Resedacea/${pname}-${version}.tar.gz";
-    sha256 = "0pz8kf9mxj0k8yp8jgmhahddz58zv2b7gnyjwng75xgsx4i55xi2";
+    url = "mirror://sourceforge/openpam/openpam/Ximenia/openpam-${version}.tar.gz";
+    hash = "sha256-DZrI9bVaYkH1Bz8T7/HpVGFCLEWsGjBEXX4QaOkdtP0=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
   meta = with lib; {
     homepage = "https://www.openpam.org";
     description = "An open source PAM library that focuses on simplicity, correctness, and cleanliness";
