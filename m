From: "Luke Sandell" <lasandell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dump1090: enable SoapySDR support
Date: Tue, 25 Jun 2024 00:11:57 +0000
Message-ID: <322294.patch.bff6a5da4353@nixpkgs.nixlore.dev>
In-Reply-To: <322294@nixpkgs.nixlore.dev>
References: <322294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322294/commits/bff6a5da435311f18619dfada589f7b248d09220
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/dump1090/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/radio/dump1090/default.nix b/pkgs/applications/radio/dump1090/default.nix
index bcbf0ab9fd15..39c7f832e09f 100644
--- a/pkgs/applications/radio/dump1090/default.nix
+++ b/pkgs/applications/radio/dump1090/default.nix
@@ -1,12 +1,13 @@
 { lib, stdenv
 , fetchFromGitHub
 , pkg-config
+, hackrf
 , libbladeRF
 , libusb1
+, limesuite
 , ncurses
 , rtl-sdr
-, hackrf
-, limesuite
+, soapysdr-with-plugins
 }:
 
 stdenv.mkDerivation rec {
@@ -23,17 +24,18 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    hackrf
     libbladeRF
     libusb1
     ncurses
     rtl-sdr
-    hackrf
+    soapysdr-with-plugins
   ] ++ lib.optional stdenv.isLinux limesuite;
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang
     "-Wno-implicit-function-declaration -Wno-int-conversion -Wno-unknown-warning-option";
 
-  buildFlags = [ "DUMP1090_VERSION=${version}" "dump1090" "view1090" ];
+  buildFlags = [ "DUMP1090_VERSION=${version}" "showconfig" "dump1090" "view1090" ];
 
   doCheck = true;
 
