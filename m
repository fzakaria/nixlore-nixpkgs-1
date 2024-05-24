From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: vendor subprojects locally
Date: Fri, 24 May 2024 12:07:38 +0000
Message-ID: <314270.patch.d3860aab8d68@nixpkgs.nixlore.dev>
In-Reply-To: <314270@nixpkgs.nixlore.dev>
References: <314270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314270/commits/d3860aab8d68d89fdb82929a4cedd636f5f357ee
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i.e. when building on arm64, we need dtc, which is not available in the tarball.
---
 .../virtualization/qemu/default.nix           | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 05f93613087b..9c59d9f68462 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchurl, fetchpatch, python3Packages, zlib, pkg-config, glib, buildPackages
+{ lib, stdenv, fetchzip, fetchpatch, python3Packages, zlib, pkg-config, glib, buildPackages
+, git, cacert
 , pixman, vde2, alsa-lib, texinfo, flex
 , bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, dtc, ninja, meson
 , sigtool
@@ -57,9 +58,22 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString toolsOnly "-utils";
   version = "8.2.4";
 
-  src = fetchurl {
+  # Upstream doesn't vendor any dependencies in their release tarball,
+  # which for example breaks during cross-compilation.
+  # So instead we just download all subprojects.
+  src = fetchzip {
     url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-7PVTf+q5JkG5nXSC9VHyGV06W9NKzvnVK/v/NTpgc5c=";
+    hash = "sha256-PY/I4qCQj6Q0n8iFzQSHMGimMk0T6o8QAzUGQjF70YI=";
+    nativeBuildInputs = [ cacert git meson ];
+    postFetch = ''
+      (
+        cd "$out"
+        for prj in subprojects/*.wrap; do
+          meson subprojects download "$(basename "$prj" .wrap)"
+          rm -rf subprojects/$(basename "$prj" .wrap)/.git
+        done
+      )
+    '';
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ]
