From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] limine: migrate to finalAttrs pattern
Date: Wed, 12 Mar 2025 16:08:18 +0000
Message-ID: <389272.patch.e46754f50980@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272/commits/e46754f5098029260513536eb99f79d218e058bb
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 44 ++++++++++++++----------------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 964fc3ee4cbf..bca6030c6303 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -18,8 +18,6 @@
 let
   stdenv = llvmPackages.stdenv;
 
-  version = "9.2.0";
-
   hasX86 =
     (if targets == [ ] then stdenv.hostPlatform.isx86_32 else (builtins.elem "i686" targets))
     || (if targets == [ ] then stdenv.hostPlatform.isx86_64 else (builtins.elem "x86_64" targets))
@@ -38,35 +36,19 @@ let
       x86_64 = [ "--enable-uefi-x86-64" ];
     }
     .${target} or (throw "Unsupported target ${target}");
-
-  configureFlags =
-    lib.optionals enableAll [ "--enable-all" ]
-    ++ lib.optionals biosSupport' [ "--enable-bios" ]
-    ++ lib.optionals (buildCDs && biosSupport') [ "--enable-bios-cd" ]
-    ++ lib.optionals buildCDs [ "--enable-uefi-cd" ]
-    ++ lib.optionals pxeSupport' [ "--enable-bios-pxe" ]
-    ++ lib.concatMap uefiFlags (
-      if targets == [ ] then [ stdenv.hostPlatform.parsed.cpu.name ] else targets
-    )
-    ++ [
-      "TOOLCHAIN_FOR_TARGET=llvm"
-      # `clang` on `PATH` has to be unwrapped, but *a* wrapped clang
-      # still needs to be available
-      "CC=${lib.getExe stdenv.cc}"
-    ];
 in
 
 # The output of the derivation is a tool to create bootable images using Limine
 # as bootloader for various platforms and corresponding binary and helper files.
-stdenv.mkDerivation {
-  inherit version configureFlags;
+stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
+  version = "9.2.0";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
-    url = "https://github.com/limine-bootloader/limine/releases/download/v${version}/limine-${version}.tar.gz";
+    url = "https://github.com/limine-bootloader/limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
     hash = "sha256-tR946s/b9RcGAFa+dJk/+Bfzf5FmE2UgdygjDVkrEgw=";
   };
 
@@ -90,11 +72,27 @@ stdenv.mkDerivation {
     "man"
   ];
 
+  configureFlags =
+    lib.optionals enableAll [ "--enable-all" ]
+    ++ lib.optionals biosSupport' [ "--enable-bios" ]
+    ++ lib.optionals (buildCDs && biosSupport') [ "--enable-bios-cd" ]
+    ++ lib.optionals buildCDs [ "--enable-uefi-cd" ]
+    ++ lib.optionals pxeSupport' [ "--enable-bios-pxe" ]
+    ++ lib.concatMap uefiFlags (
+      if targets == [ ] then [ stdenv.hostPlatform.parsed.cpu.name ] else targets
+    )
+    ++ [
+      "TOOLCHAIN_FOR_TARGET=llvm"
+      # `clang` on `PATH` has to be unwrapped, but *a* wrapped clang
+      # still needs to be available
+      "CC=${lib.getExe stdenv.cc}"
+    ];
+
   passthru.tests = nixosTests.limine;
 
   meta = {
     homepage = "https://limine-bootloader.org/";
-    changelog = "https://raw.githubusercontent.com/limine-bootloader/limine/refs/tags/v${version}/ChangeLog";
+    changelog = "https://raw.githubusercontent.com/limine-bootloader/limine/refs/tags/v${finalAttrs.version}/ChangeLog";
     description = "Limine Bootloader";
     mainProgram = "limine";
     # The platforms on that the Limine binary and helper tools can run, not
@@ -118,4 +116,4 @@ stdenv.mkDerivation {
       surfaceflinger
     ];
   };
-}
+})
