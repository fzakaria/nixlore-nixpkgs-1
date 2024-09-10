From: "Philipp Schuster" <phip1611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] limine: 7.9.1 -> 8.0.11 + fix build
Date: Tue, 10 Sep 2024 12:50:35 +0000
Message-ID: <341002.patch.17e259e92dca@nixpkgs.nixlore.dev>
In-Reply-To: <341002@nixpkgs.nixlore.dev>
References: <341002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341002/commits/17e259e92dca8574ffe93b5eb336228e4c5963e8
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pragmatic approach to fix the build problems with the cross-compiled bootloader
artifacts. Note that a useful Limine distribution needs a host-tool and cross-compiled
bootloader-artifacts.

As the Nix derivation broke and was not easily fixable, and because Limine reliably
create release tags with the artifacts, we leverage them. This is not the most
"Nixy" solution but a pragmatic step forward.

Unfortunately, we are losing the manpage output this way.
---
 pkgs/by-name/li/limine/package.nix | 63 +++++++++++++++---------------
 1 file changed, 32 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index eade9bd2d631..65d82ef8100d 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -1,48 +1,49 @@
-# Builds limine with all available features.
-
+# Derivation containing the Limine host tool and the compiled bootloader
+# artifacts for all supported architectures.
 {
-  # Helpers
-  stdenv
-, fetchurl
-, lib
-, # Dependencies
-  llvmPackages
-, mtools
-, nasm
+  stdenv,
+  fetchurl,
+  lib,
 }:
 
 let
-  version = "7.9.1";
+  version = "8.0.11";
 in
-# The output of the derivation is a tool to create bootable images using Limine
-# as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation {
   inherit version;
   pname = "limine";
-  # We don't use the Git source but the release tarball, as the source has a
-  # `./bootstrap` script performing network access to download resources.
-  # Packaging that in Nix is very cumbersome.
+  # We download the source to build the host tool and the pre cross-compiled
+  # bootloader artifacts for all architectures. Experiences showed that it is
+  # cumbersome to build them in a Nix derivation.
   src = fetchurl {
-    url = "https://github.com/limine-bootloader/limine/releases/download/v${version}/limine-${version}.tar.gz";
-    sha256 = "sha256-cR6ilV5giwvbqUoOGbnXQnqZzUz/oL7OGZPYNoFKvy0=";
+    url = "https://github.com/limine-bootloader/limine/archive/refs/tags/v${version}-binary.tar.gz";
+    sha256 = "sha256-A0CYnQSs546h1h0pqiEdvPS9tHWrzDtxZ1l1CZmSnFw=";
   };
 
-  nativeBuildInputs = [
-    llvmPackages.bintools
-    # gcc is used for the host tool, while clang is used for the bootloader.
-    llvmPackages.clang
-    llvmPackages.lld
-    mtools
-    nasm
-  ];
+  doConfigure = false;
+  doCheck = false;
 
-  configureFlags = [
-    "--enable-all"
-  ];
+  installPhase = ''
+    runHook preInstall
 
-  installFlags = [ "destdir=$out" "manprefix=/share" ];
+    # The host tool
+    mkdir -p $out/bin
+    cp limine $out/bin
 
-  outputs = [ "out" "doc" "dev" "man" ];
+    # Cross-compiled bootloader artifacts
+    mkdir -p $out/share/limine
+    find -name '*.EFI' -exec cp {} $out/share/limine \;
+    find -name '*.bin' -exec cp {} $out/share/limine \;
+    find -name 'limine.bin' -exec cp {} $out/share/limine \;
+    cp limine-bios.sys $out/share/limine
+
+    runHook postInstall
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   meta = with lib; {
     homepage = "https://limine-bootloader.org/";
