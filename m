From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binwalk: add PATH wrapper
Date: Thu, 24 Apr 2025 17:28:32 +0000
Message-ID: <401501.patch.075158371ad6@nixpkgs.nixlore.dev>
In-Reply-To: <401501@nixpkgs.nixlore.dev>
References: <401501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401501/commits/075158371ad6cbe6bf687db6e57e3dbc4cc576bc
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binwalk/package.nix | 64 ++++++++++++++++++-----------
 1 file changed, 40 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
index 538c23dcf9af..69b3d8405d18 100644
--- a/pkgs/by-name/bi/binwalk/package.nix
+++ b/pkgs/by-name/bi/binwalk/package.nix
@@ -33,55 +33,44 @@
   xz,
   zlib,
   zstd,
-  _7zz,
+  p7zip,
+  makeBinaryWrapper,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "binwalk";
   version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "ReFirmLabs";
     repo = "binwalk";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-em+jOnhCZH5EEJrhXTHmxiwpMcBr5oNU1+5IJ1H/oco=";
   };
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-cnJVeuvNNApEHqgZDcSgqkH3DKAr8+HkqXUH9defTCA=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    makeBinaryWrapper
+  ];
 
   # https://github.com/ReFirmLabs/binwalk/commits/master/dependencies
   buildInputs = [
     bzip2
-    cabextract
-    dmg2img
     dtc
-    dumpifs
     fontconfig
-    gnutar
-    jefferson
-    lzfse
     lzo
-    lzop
-    lz4
     openssl_3
     python3.pkgs.python-lzo
-    sasquatch
-    sleuthkit
-    srec2bin
-    ubi_reader
     ucl
-    uefi-firmware-parser
-    unyaffs
     unzip
-    vmlinux-to-elf
     xz
     zlib
-    zstd
-    _7zz
-  ] ++ lib.optionals enableUnfree [ unrar ];
+  ];
+
+  dontUseCargoParallelTests = true;
 
   # skip broken tests
   checkFlags =
@@ -110,10 +99,37 @@ rustPlatform.buildRustPackage rec {
   doInstallCheck = true;
   versionCheckProgramArg = "-V";
 
+  postInstall = ''
+    wrapProgram $out/bin/binwalk --suffix PATH : ${
+      lib.makeBinPath (
+        [
+          p7zip
+          cabextract
+          dmg2img
+          dumpifs
+          jefferson
+          vmlinux-to-elf
+          lz4
+          lzfse
+          lzop
+          sasquatch
+          srec2bin
+          gnutar
+          sleuthkit
+          ubi_reader
+          uefi-firmware-parser
+          unyaffs
+          zstd
+        ]
+        ++ lib.optionals enableUnfree [ unrar ]
+      )
+    }
+  '';
+
   meta = {
     description = "Firmware Analysis Tool";
     homepage = "https://github.com/ReFirmLabs/binwalk";
-    changelog = "https://github.com/ReFirmLabs/binwalk/releases/tag/v${version}";
+    changelog = "https://github.com/ReFirmLabs/binwalk/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
@@ -122,4 +138,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "binwalk";
   };
-}
+})
