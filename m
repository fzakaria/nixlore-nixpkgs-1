From: "Josh Pearce" <joshua.pearce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapyrtlsdr: change dependency rtl-sdr -> rtl-sdr-osmocom
Date: Sun, 14 Apr 2024 10:59:10 +0000
Message-ID: <304002.patch.202a9cb8f827@nixpkgs.nixlore.dev>
In-Reply-To: <304002@nixpkgs.nixlore.dev>
References: <304002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304002/commits/202a9cb8f8277be3886a1ee9c0c8ddcf1d61116b
X-GitHub-Login: joshpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapyrtlsdr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/soapyrtlsdr/default.nix b/pkgs/applications/radio/soapyrtlsdr/default.nix
index 80ea41e4f950..2cbb5e89ea45 100644
--- a/pkgs/applications/radio/soapyrtlsdr/default.nix
+++ b/pkgs/applications/radio/soapyrtlsdr/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , cmake
 , pkg-config
-, rtl-sdr
+, rtl-sdr-osmocom
 , soapysdr
 , libobjc
 , IOKit
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ rtl-sdr soapysdr ]
+  buildInputs = [ rtl-sdr-osmocom soapysdr ]
     ++ lib.optionals stdenv.isDarwin [ libobjc IOKit Security ];
 
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
