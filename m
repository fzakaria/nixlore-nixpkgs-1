From: "Robert Kovacsics" <robert.kovacsics@cambridgeconsultants.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpiboot: Fix bootfiles location (use INSTALL_PREFIX)
Date: Thu, 20 Mar 2025 02:16:16 +0000
Message-ID: <391442.patch.adc17a6105c5@nixpkgs.nixlore.dev>
In-Reply-To: <391442@nixpkgs.nixlore.dev>
References: <391442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391442/commits/adc17a6105c58b7f56897ef1b85f11d68aa9046c
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since
https://github.com/raspberrypi/usbboot/commit/0952ce01e1d42a59aeaccb998a58b840393740b3
the rpiboot package doesn't hard-code the path, but uses INSTALL_PREFIX,
so we should use that to properly configure the default location for the
bootfiles.
---
 pkgs/by-name/rp/rpiboot/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index a3cbf58f7cd4..7f0a68862f7a 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -22,15 +22,10 @@ stdenv.mkDerivation rec {
   buildInputs = [ libusb1 ];
   nativeBuildInputs = [ pkg-config ];
 
-  patchPhase = ''
-    sed -i "s@/usr/@$out/@g" main.c
-  '';
+  makeFlags = [ "INSTALL_PREFIX=$(out)" ];
 
-  installPhase = ''
+  preInstall = ''
     mkdir -p $out/bin
-    mkdir -p $out/share/rpiboot
-    cp rpiboot $out/bin
-    cp -r msd firmware eeprom-erase mass-storage-gadget* recovery* secure-boot* rpi-eeprom rpi-imager-embedded $out/share/rpiboot
   '';
 
   passthru.updateScript = gitUpdater { };
