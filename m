From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensc: fix strictDeps build
Date: Tue, 14 Jan 2025 18:10:06 +0000
Message-ID: <373798.patch.3dd58b0beeeb@nixpkgs.nixlore.dev>
In-Reply-To: <373798@nixpkgs.nixlore.dev>
References: <373798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373798/commits/3dd58b0beeeb5eb055b4f86dcc98d101c958818b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensc/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opensc/package.nix b/pkgs/by-name/op/opensc/package.nix
index 82b371875ce4..5a5008819d81 100644
--- a/pkgs/by-name/op/opensc/package.nix
+++ b/pkgs/by-name/op/opensc/package.nix
@@ -15,7 +15,6 @@
   libxslt,
   docbook_xml_dtd_412,
   darwin,
-  buildPackages,
   nix-update-script,
   withApplePCSC ? stdenv.hostPlatform.isDarwin,
 }:
@@ -34,6 +33,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    libxslt # xsltproc
   ];
   buildInputs =
     [
@@ -42,7 +42,6 @@ stdenv.mkDerivation rec {
       openssl
       libassuan
       libXt
-      libxslt
       libiconv
       docbook_xml_dtd_412
     ]
@@ -68,9 +67,6 @@ stdenv.mkDerivation rec {
       else
         "${lib.getLib pcsclite}/lib/libpcsclite${stdenv.hostPlatform.extensions.sharedLibrary}"
     }"
-    (lib.optionalString (
-      stdenv.hostPlatform != stdenv.buildPlatform
-    ) "XSLTPROC=${buildPackages.libxslt}/bin/xsltproc")
   ];
 
   PCSC_CFLAGS = lib.concatStringsSep " " (
