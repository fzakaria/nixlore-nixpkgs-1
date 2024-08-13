From: "Panakotta00" <panakotta00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrpp: Fix SoapySDR dependency
Date: Tue, 13 Aug 2024 13:17:05 +0000
Message-ID: <334384.patch.c206b4a28be2@nixpkgs.nixlore.dev>
In-Reply-To: <334384@nixpkgs.nixlore.dev>
References: <334384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334384/commits/c206b4a28be2d18de12609f2f840bace1bf6ad57
X-GitHub-Login: Panakotta00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the SoapySDR dependency of SDR++ to use the package `soapysdr-with-plugins` which follows correct usage of SoapySDR.
---
 pkgs/applications/radio/sdrpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/sdrpp/default.nix b/pkgs/applications/radio/sdrpp/default.nix
index 1ae5c028d28e..3ce8f1f7f4ff 100644
--- a/pkgs/applications/radio/sdrpp/default.nix
+++ b/pkgs/applications/radio/sdrpp/default.nix
@@ -13,7 +13,7 @@
 , rtl_sdr_source ? true, rtl-sdr-osmocom, libusb1  # osmocom better w/ rtlsdr v4
 , rtl_tcp_source ? true
 , sdrplay_source ? false, sdrplay
-, soapy_source ? true, soapysdr
+, soapy_source ? true, soapysdr-with-plugins
 , spyserver_source ? true
 , usrp_source	? false, uhd, boost
 
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional limesdr_source limesuite
     ++ lib.optionals rtl_sdr_source [ rtl-sdr-osmocom libusb1 ]
     ++ lib.optional sdrplay_source sdrplay
-    ++ lib.optional soapy_source soapysdr
+    ++ lib.optional soapy_source soapysdr-with-plugins
     ++ lib.optionals plutosdr_source [ libiio libad9361 ]
     ++ lib.optionals usrp_source [ uhd boost ]
     ++ lib.optional audio_sink rtaudio
