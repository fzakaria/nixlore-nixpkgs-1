From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] segger-jlink: add Darwin support
Date: Tue, 08 Apr 2025 20:42:26 +0000
Message-ID: <397211.patch.75cc94944b00@nixpkgs.nixlore.dev>
In-Reply-To: <397211@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211/commits/75cc94944b0044f3e7d81b37eb3fd9c442424349
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/by-name/se/segger-jlink/package.nix | 58 +++++++++++++++++++++++-
 pkgs/by-name/se/segger-jlink/source.nix  | 12 +++++
 pkgs/by-name/se/segger-jlink/update.py   |  2 +
 3 files changed, 71 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
index 7e46d1c430f0..c0a4ee43bbeb 100644
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ b/pkgs/by-name/se/segger-jlink/package.nix
@@ -4,6 +4,11 @@
   fetchurl,
   callPackage,
   autoPatchelfHook,
+  cpio,
+  gzip,
+  makeWrapper,
+  rsync,
+  xar,
   udev,
   config,
   acceptLicense ? config.segger-jlink.acceptLicense or false,
@@ -148,7 +153,58 @@ let
     '';
   };
 
-  buildAttrs = if stdenv.isLinux then buildAttrsLinux else throw "platform not supported";
+  buildAttrsDarwin = {
+    nativeBuildInputs = [
+      cpio
+      gzip # gunzip
+      makeWrapper
+      rsync
+      xar
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      xar -xf $src
+
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      # segger package
+      mkdir JLINK
+      pushd JLINK
+      cat ../JLink.pkg/Payload | gunzip -dc | cpio -i
+      rsync -rtl ./Applications $out/
+      popd
+
+      # By default, the package unpacks a symlink to an absolute path:
+      # JLink -> /Applications/SEGGER/JLink_V824
+      # ... replace with a relative symlink to the package contents themselves.
+      ln -rsf $out/Applications/SEGGER/{JLink_V${version},JLink}
+
+      # autoPatchelfHook is broken, manually wrap binaries before linking them into $out/bin
+      LDPATH=$out/Applications/SEGGER/JLink_V${version}
+      mkdir -p $out/bin
+      find $out -type f -executable ! -name "*.dylib" -print0 | while read -d $'\0' e; do
+        wrapProgram "$e" --set LD_LIBRARY_PATH $LDPATH --set DYLD_LIBRARY_PATH $LDPATH
+        ln -rs "$e" $out/bin/
+      done
+
+      runHook postInstall
+    '';
+
+  };
+
+  buildAttrs =
+    if stdenv.isLinux then
+      buildAttrsLinux
+    else if stdenv.isDarwin then
+      buildAttrsDarwin
+    else
+      throw "platform not supported";
 
 in
 stdenv.mkDerivation (
diff --git a/pkgs/by-name/se/segger-jlink/source.nix b/pkgs/by-name/se/segger-jlink/source.nix
index 51aef5e899ad..1eb982ce80e5 100644
--- a/pkgs/by-name/se/segger-jlink/source.nix
+++ b/pkgs/by-name/se/segger-jlink/source.nix
@@ -24,4 +24,16 @@
     ext = "tgz";
     hash = "sha256-mLl/qNtxMfFOe/M0fCZnnebei7E2ON4gvE9Q7XIufag=";
   };
+  aarch64-darwin = {
+    os = "MacOSX";
+    name = "arm64";
+    ext = "pkg";
+    hash = "sha256-GKlWof4XdxEwW7G8YmhdfjjJpXEXICqWapI7fly8Uvg=";
+  };
+  x86_64-darwin = {
+    os = "MacOSX";
+    name = "x86_64";
+    ext = "pkg";
+    hash = "sha256-LWLUdzNVkN60qET7vhvLCoepg7kuHPqs2bZspRzZkGo=";
+  };
 }
diff --git a/pkgs/by-name/se/segger-jlink/update.py b/pkgs/by-name/se/segger-jlink/update.py
index 8f1e3f0b45bd..35e8586beb67 100755
--- a/pkgs/by-name/se/segger-jlink/update.py
+++ b/pkgs/by-name/se/segger-jlink/update.py
@@ -17,6 +17,8 @@ ARCH_MAP = {
     'i686-linux': Arch(os='Linux', name='i386', ext='tgz'),
     'aarch64-linux': Arch(os='Linux', name='arm64', ext='tgz'),
     'armv7l-linux': Arch(os='Linux', name='arm', ext='tgz'),
+    'aarch64-darwin': Arch(os='MacOSX', name='arm64', ext='pkg'),
+    'x86_64-darwin': Arch(os='MacOSX', name='x86_64', ext='pkg'),
 }
 
 
