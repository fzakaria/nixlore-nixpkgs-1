From: "Qubic" <ThatQubicWah@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binwalk: add PATH wrapper
Date: Mon, 03 Mar 2025 16:09:19 +0000
Message-ID: <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
In-Reply-To: <386768@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768/commits/6c34c2b80af653df8b34c4e4a8faa96e6a76d721
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binwalk/package.nix | 62 ++++++++++++++++++-----------
 1 file changed, 38 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
index 538c23dcf9af..0be77d636b90 100644
--- a/pkgs/by-name/bi/binwalk/package.nix
+++ b/pkgs/by-name/bi/binwalk/package.nix
@@ -4,7 +4,6 @@
   dmg2img,
   dtc,
   dumpifs,
-  enableUnfree ? false,
   fetchFromGitHub,
   fontconfig,
   gnutar,
@@ -34,54 +33,43 @@
   zlib,
   zstd,
   _7zz,
+  makeWrapper,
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
+    makeWrapper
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
@@ -110,16 +98,42 @@ rustPlatform.buildRustPackage rec {
   doInstallCheck = true;
   versionCheckProgramArg = "-V";
 
+  postInstall = ''
+    wrapProgram $out/bin/binwalk --suffix PATH : ${
+      lib.makeBinPath [
+        _7zz
+        cabextract
+        dmg2img
+        dumpifs
+        jefferson
+        vmlinux-to-elf
+        lz4
+        lzfse
+        lzop
+        sasquatch
+        srec2bin
+        gnutar
+        sleuthkit
+        unrar
+        ubi_reader
+        uefi-firmware-parser
+        unyaffs
+        zstd
+      ]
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
       koral
       felbinger
+      qubic
     ];
     mainProgram = "binwalk";
   };
-}
+})
