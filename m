From: "Josh Pearce" <joshua.pearce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl_433: change dependency rtl-sdr -> rtl-sdr-osmocom
Date: Sun, 14 Apr 2024 10:59:04 +0000
Message-ID: <304001.patch.01da54ec41bd@nixpkgs.nixlore.dev>
In-Reply-To: <304001@nixpkgs.nixlore.dev>
References: <304001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304001/commits/01da54ec41bd18f5a88a48e187401ee1fb6485f1
X-GitHub-Login: joshpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rtl_433/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/rtl_433/default.nix b/pkgs/applications/radio/rtl_433/default.nix
index 46b9a9ed2ea3..d5743961be56 100644
--- a/pkgs/applications/radio/rtl_433/default.nix
+++ b/pkgs/applications/radio/rtl_433/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config
-, libusb1, rtl-sdr, soapysdr-with-plugins
+, libusb1, rtl-sdr-osmocom, soapysdr-with-plugins
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config cmake ];
 
-  buildInputs = [ libusb1 rtl-sdr soapysdr-with-plugins ];
+  buildInputs = [ libusb1 rtl-sdr-osmocom soapysdr-with-plugins ];
 
   doCheck = true;
 
