From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] androidenv: emulator: support 35.5.x
Date: Wed, 05 Feb 2025 08:21:59 +0000
Message-ID: <379534.patch.96ca0bd0cb7f@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534/commits/96ca0bd0cb7f0cf734fe69a7dec088af2254b924
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/emulator.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index e513b7df1b0d..e2f724ada13c 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -36,6 +36,8 @@ deployAndroidPackage {
         nss
         nspr
         alsa-lib
+        llvmPackages_15.libllvm.lib
+        waylandpp.lib
       ]
     )
     ++ (with pkgs.xorg; [
@@ -52,6 +54,7 @@ deployAndroidPackage {
       libICE
       libSM
       libxkbfile
+      libxshmfence
     ])
     ++ lib.optional (os == "linux" && stdenv.isx86_64) pkgsi686Linux.glibc;
   patchInstructions = lib.optionalString (os == "linux") ''
@@ -66,6 +69,10 @@ deployAndroidPackage {
       patchelf --replace-needed libtiff.so.5 libtiff.so "$file" || true
     done
 
+    for file in $out/libexec/android-sdk/emulator/lib64/vulkan/libvulkan_lvp.so; do
+      patchelf --replace-needed libLLVM-15.so.1 libLLVM-15.so "$file" || true
+    done
+
     autoPatchelf $out
 
     # Wrap emulator so that it can load required libraries at runtime
