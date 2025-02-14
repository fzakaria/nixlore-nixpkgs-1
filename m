From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] flashrom: build with meson
Date: Fri, 14 Feb 2025 21:33:42 +0000
Message-ID: <382143.patch.a0e49b02711f@nixpkgs.nixlore.dev>
In-Reply-To: <382143@nixpkgs.nixlore.dev>
References: <382143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382143/commits/a0e49b02711fbc4ee6c4aa780096a8517b4c3c7b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the 1.4.0 release notes, Meson will be the only supported build
system for future versions.
---
 pkgs/by-name/fl/flashrom/package.nix | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fl/flashrom/package.nix b/pkgs/by-name/fl/flashrom/package.nix
index 7218a72d848d..287786e7ca8f 100644
--- a/pkgs/by-name/fl/flashrom/package.nix
+++ b/pkgs/by-name/fl/flashrom/package.nix
@@ -1,13 +1,17 @@
 {
   fetchurl,
   stdenv,
-  installShellFiles,
+  bash-completion,
+  cmocka,
   lib,
   libftdi1,
   libjaylink,
   libusb1,
+  meson,
+  ninja,
   pciutils,
   pkg-config,
+  sphinx,
   jlinkSupport ? false,
 }:
 
@@ -21,15 +25,19 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
-    installShellFiles
+    sphinx
+    bash-completion
   ];
   buildInputs =
     [
+      cmocka
       libftdi1
       libusb1
     ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pciutils ]
+    ++ lib.optionals (!stdenv.isDarwin) [ pciutils ]
     ++ lib.optional jlinkSupport libjaylink;
 
   postPatch = ''
@@ -37,20 +45,8 @@ stdenv.mkDerivation rec {
       --replace 'GROUP="plugdev"' 'TAG+="uaccess", TAG+="udev-acl"'
   '';
 
-  makeFlags =
-    [
-      "PREFIX=$(out)"
-      "libinstall"
-    ]
-    ++ lib.optional jlinkSupport "CONFIG_JLINK_SPI=yes"
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-      "CONFIG_INTERNAL_X86=no"
-      "CONFIG_INTERNAL_DMI=no"
-      "CONFIG_RAYER_SPI=no"
-    ];
-
   postInstall = ''
-    install -Dm644 util/flashrom_udev.rules $out/lib/udev/rules.d/flashrom.rules
+    install -Dm644 $NIX_BUILD_TOP/$sourceRoot/util/flashrom_udev.rules $out/lib/udev/rules.d/flashrom.rules
   '';
 
   NIX_CFLAGS_COMPILE = lib.optionalString (
