From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openpam: 20170430 -> 20230627
Date: Fri, 31 May 2024 02:11:51 +0000
Message-ID: <316046.patch.d30ba201bf21@nixpkgs.nixlore.dev>
In-Reply-To: <316046@nixpkgs.nixlore.dev>
References: <316046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316046/commits/d30ba201bf2159ba55a936560b53f9cf76a34cfd
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.des.dev/OpenPAM/OpenPAM/wiki/Releases-Ximenia
https://git.des.dev/OpenPAM/OpenPAM/wiki/Releases-Tabebuia

Fixes errata: https://git.des.dev/OpenPAM/OpenPAM/wiki/Errata
---
 pkgs/by-name/op/openpam/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openpam/package.nix b/pkgs/by-name/op/openpam/package.nix
index 9f7f1b7bf415..f0e823780a4a 100644
--- a/pkgs/by-name/op/openpam/package.nix
+++ b/pkgs/by-name/op/openpam/package.nix
@@ -1,14 +1,26 @@
-{ stdenv, fetchurl, lib }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  pkg-config,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openpam";
-  version = "20170430";
+  version = "20230627";
 
   src = fetchurl {
-    url = "mirror://sourceforge/openpam/openpam/Resedacea/${pname}-${version}.tar.gz";
-    sha256 = "0pz8kf9mxj0k8yp8jgmhahddz58zv2b7gnyjwng75xgsx4i55xi2";
+    url = "mirror://sourceforge/openpam/openpam/Ximenia/openpam-${finalAttrs.version}.tar.gz";
+    hash = "sha256-DZrI9bVaYkH1Bz8T7/HpVGFCLEWsGjBEXX4QaOkdtP0=";
   };
 
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+
+  __structuredAttrs = true;
+
   meta = with lib; {
     homepage = "https://www.openpam.org";
     description = "Open source PAM library that focuses on simplicity, correctness, and cleanliness";
@@ -16,4 +28,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ matthewbauer ];
     license = licenses.bsd3;
   };
-}
+})
