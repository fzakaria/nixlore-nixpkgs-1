From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pappl: format via nixfmt
Date: Tue, 15 Oct 2024 22:49:31 +0000
Message-ID: <348908.patch.740ad128e263@nixpkgs.nixlore.dev>
In-Reply-To: <348908@nixpkgs.nixlore.dev>
References: <348908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348908/commits/740ad128e263394fba709b23685f723dd289a948
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/printing/pappl/default.nix | 62 ++++++++++++--------
 1 file changed, 36 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
index a9b778ab32ac..54343e4e08c3 100644
--- a/pkgs/applications/printing/pappl/default.nix
+++ b/pkgs/applications/printing/pappl/default.nix
@@ -1,13 +1,17 @@
-{ lib, stdenv, fetchFromGitHub
-, avahi
-, cups
-, gnutls
-, libjpeg
-, libpng
-, libusb1
-, pkg-config
-, withPAMSupport ? true, pam
-, zlib
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  avahi,
+  cups,
+  gnutls,
+  libjpeg,
+  libpng,
+  libusb1,
+  pkg-config,
+  withPAMSupport ? true,
+  pam,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,26 +25,32 @@ stdenv.mkDerivation rec {
     hash = "sha256-Npry3H+QbAH19hoqAZuOwjpZwCPhOLewD8uKZlo4gdQ=";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   nativeBuildInputs = [
     pkg-config
   ];
 
-  buildInputs = [
-    cups
-    libjpeg
-    libpng
-    libusb1
-    zlib
-  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    # upstream mentions these are not needed for Mac
-    # see: https://github.com/michaelrsweet/pappl#requirements
-    avahi
-    gnutls
-  ] ++ lib.optionals withPAMSupport [
-    pam
-  ];
+  buildInputs =
+    [
+      cups
+      libjpeg
+      libpng
+      libusb1
+      zlib
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      # upstream mentions these are not needed for Mac
+      # see: https://github.com/michaelrsweet/pappl#requirements
+      avahi
+      gnutls
+    ]
+    ++ lib.optionals withPAMSupport [
+      pam
+    ];
 
   # testing requires some networking
   # doCheck = true;
@@ -59,6 +69,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/michaelrsweet/pappl";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux; # should also work for darwin, but requires additional work
-    maintainers = [lib.maintainers.NotAShelf];
+    maintainers = [ lib.maintainers.NotAShelf ];
   };
 }
