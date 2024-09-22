From: "MinerSebas" <scherthan_sebastian@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypi-eeprom: Add flashrom to path
Date: Sun, 22 Sep 2024 13:15:21 +0000
Message-ID: <343718.patch.4f959fdb3061@nixpkgs.nixlore.dev>
In-Reply-To: <343718@nixpkgs.nixlore.dev>
References: <343718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343718/commits/4f959fdb30615232c3417b0ebc9c525a2ff04c0a
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script prefers to use flashrom to update raspberrypi 5 devices.
---
 pkgs/by-name/ra/raspberrypi-eeprom/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
index 8f46010cce05..8dc780eedfc1 100644
--- a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
+++ b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
@@ -5,6 +5,7 @@
 , python3
 , binutils-unwrapped
 , findutils
+, flashrom
 , gawk
 , kmod
 , pciutils
@@ -52,6 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         --prefix PATH : "${lib.makeBinPath ([
           binutils-unwrapped
           findutils
+          flashrom
           gawk
           kmod
           pciutils
