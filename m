From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] seabios: new parameter ___build-type
Date: Wed, 18 Sep 2024 01:40:52 +0000
Message-ID: <342692.patch.525eebaa3d30@nixpkgs.nixlore.dev>
In-Reply-To: <342692@nixpkgs.nixlore.dev>
References: <342692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342692/commits/525eebaa3d30267cc52e5f8b731a9d5aa32d9c64
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can assume the values "coreboot", "csm" and "qemu".

The triple-underscored kebab-cased format is a poor man's mitigation for the
problem of unexpected shadowing.
---
 pkgs/by-name/se/seabios/package.nix | 31 +++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
index 992082babeab..0e0fc06aeb16 100644
--- a/pkgs/by-name/se/seabios/package.nix
+++ b/pkgs/by-name/se/seabios/package.nix
@@ -5,8 +5,33 @@
   python3,
   stdenv,
   writeText,
+  # Configurable options
+  ___build-type ? "csm",
 }:
 
+assert lib.elem (___build-type) [
+  "coreboot"
+  # SeaBIOS with CSM (Compatible Support Module) support; learn more at
+  # https://www.electronicshub.org/what-is-csm-bios/
+  "csm"
+  "qemu"
+];
+let
+  biosfile =
+    {
+      "coreboot" = "bios.bin.elf";
+      "csm" = "Csm16.bin";
+      "qemu" = "bios.bin";
+    }
+    .${___build-type};
+  configuration-string =
+    {
+      "coreboot" = "CONFIG_COREBOOT";
+      "csm" = "CONFIG_CSM";
+      "qemu" = "CONFIG_QEMU";
+    }
+    .${___build-type};
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "seabios";
   version = "1.16.3";
@@ -43,9 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       config = writeText "config.txt" (
         lib.generators.toKeyValue { } {
-          # SeaBIOS with CSM (Compatible Support Module) support; learn more at
-          # https://www.electronicshub.org/what-is-csm-bios/
-          "CONFIG_CSM" = "y";
+          "${configuration-string}" = "y";
           "CONFIG_PERMIT_UNALIGNED_PCIROM" = "y";
           "CONFIG_QEMU_HARDWARE" = "y";
         }
@@ -61,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -pv ''${!outputDoc}/share/doc/seabios-${finalAttrs.version}/
     cp -v docs/* ''${!outputDoc}/share/doc/seabios-${finalAttrs.version}/
-    install -Dm644 out/Csm16.bin -t $out/share/seabios/
+    install -Dm644 out/${biosfile} -t $out/share/seabios/
 
     runHook postInstall
   '';
