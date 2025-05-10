From: "Maya Doshi" <maya-doshi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] exactaudiocopy: replace cygwin source url
Date: Sat, 10 May 2025 14:23:56 +0000
Message-ID: <405903.patch.34ac7828c5c1@nixpkgs.nixlore.dev>
In-Reply-To: <405903@nixpkgs.nixlore.dev>
References: <405903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405903/commits/34ac7828c5c1119a9e3771253d619e11fac5a15a
X-GitHub-Login: maya-doshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cygwin deprecated their snapshots but the kernel still hosts binary
builds
---
 pkgs/by-name/ex/exactaudiocopy/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ex/exactaudiocopy/package.nix b/pkgs/by-name/ex/exactaudiocopy/package.nix
index b173675d9672..ad4ab754c934 100644
--- a/pkgs/by-name/ex/exactaudiocopy/package.nix
+++ b/pkgs/by-name/ex/exactaudiocopy/package.nix
@@ -20,9 +20,9 @@ let
     sha256 = "8291d33104ebab2619ba8d85744083e241330a286f5bd7d54c7b0eb08f2b84c1";
   };
 
-  cygwin_dll = fetchurl {
-    url = "https://cygwin.com/snapshots/x86/cygwin1-20220301.dll.xz";
-    sha256 = "0zxn0r5q69fhciy0mrplhxj1hxwy3sq4k1wdy6n6kyassm4zyz1x";
+  cygwin = fetchurl {
+    url = "https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.1-1-x86_64.tar.xz";
+    sha256 = "45d1c76a15426209c20a8d4df813e94fbd17bd5d85ad4d742515ff432400143e";
   };
 
   patched_eac = stdenv.mkDerivation {
@@ -40,9 +40,11 @@ let
       cd $_tmp
       7z x -aoa ${eac_exe}
       chmod -R 755 .
-      cp ${cygwin_dll} cygwin1.dll.xz
-      xz --decompress cygwin1.dll.xz
-      mv cygwin1.dll CDRDAO/
+      cp ${cygwin} cygwin1.tar.xz
+      tar xf cygwin1.tar.xz
+      mv usr/bin/cygwin1.dll CDRDAO/
+      rm -rf usr
+      rm cygwin1.tar.xz
       cp -r * $out
       7z x EAC.exe
       convert .rsrc/1033/ICON/29.ico -thumbnail 128x128 -alpha on -background none -flatten "$out/eac.ico.128.png"
