From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] seabios: new parameter ___build-type
Date: Mon, 14 Oct 2024 14:00:36 +0000
Message-ID: <348537.patch.4d1dc3004b65@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/4d1dc3004b65dfe1ec727455dd9c600e450592e4
X-GitHub-Login: yuanwang-wf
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
