From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] armTrustedFirmwareTools: 2.10.0 -> 2.12.0
Date: Fri, 31 Jan 2025 07:15:57 +0000
Message-ID: <378215.patch.3398ff7c1a23@nixpkgs.nixlore.dev>
In-Reply-To: <378215@nixpkgs.nixlore.dev>
References: <378215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378215/commits/3398ff7c1a2324eabe0a2dbda725bdcc437085b7
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces the usage of GNU's C Compiler to as an assembler
because GNU's assembler does not recognize the `-x` option provided to
it.

Disable LTO because it causes a build failure for the package
armTrustedFirmwareAllwinner.

Closes #373685
---
 pkgs/misc/arm-trusted-firmware/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index f9d107f12ffa..42e9d711a547 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -26,13 +26,13 @@ let
            stdenv.mkDerivation (rec {
 
     pname = "arm-trusted-firmware${lib.optionalString (platform != null) "-${platform}"}";
-    version = "2.10.0";
+    version = "2.12.0";
 
     src = fetchFromGitHub {
       owner = "ARM-software";
       repo = "arm-trusted-firmware";
-      rev = "v${version}";
-      hash = "sha256-CAuftVST9Fje/DWaaoX0K2SfWwlGMaUFG4huuwsTOSU=";
+      tag = "v${version}";
+      hash = "sha256-PCUKLfmvIBiJqVmKSUKkNig1h44+4RypZ04BvJ+HP6M=";
     };
 
     patches = lib.optionals deleteHDCPBlobBeforeBuild [
@@ -52,6 +52,7 @@ let
     buildInputs = [ openssl ];
 
     makeFlags = [
+      "CC=$(CC_FOR_BUILD)"
       "HOSTCC=$(CC_FOR_BUILD)"
       "M0_CROSS_COMPILE=${pkgsCross.arm-embedded.stdenv.cc.targetPrefix}"
       "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
@@ -59,6 +60,13 @@ let
       # `warning: /build/source/build/rk3399/release/bl31/bl31.elf has a LOAD segment with RWX permissions`
       # See also: https://developer.trustedfirmware.org/T996
       "LDFLAGS=-no-warn-rwx-segments"
+      # GNU's assembler doesn't recognize the `-x` option, so instead,
+      # use the GNU C compiler, which does recognize it.
+      "AS=$(CC_FOR_BUILD)"
+      "HOSTAS=$(CC_FOR_BUILD)"
+      # LTO is enabled by default and causes an error while building `armTrustedFirmwareAllwinner`
+      # `/nix/store/sqqa2hz569dcdv34y2c96gxzldpalp5q-binutils-2.43.1/bin/ld: /build/source/build/sun50i_a64/release/bl31/simd_ctx.o: plugin needed to handle lto object`
+      ''CFLAGS="-fno-lto"''
     ] ++ (lib.optional (platform != null) "PLAT=${platform}")
       ++ extraMakeFlags;
 
