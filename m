From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epson_201207w: 1.0.0 -> 1.0.1
Date: Thu, 06 Feb 2025 07:12:49 +0000
Message-ID: <379773.patch.09b2a1dccce7@nixpkgs.nixlore.dev>
In-Reply-To: <379773@nixpkgs.nixlore.dev>
References: <379773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379773/commits/09b2a1dccce7267d4eddd49a81fee1b0ca71a858
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download links have changed and seem to have random parts. Thus I
remove the version variable from it, since in future updates the link
will have to be fetched manually.

The filter version is also different from the package version, so a
separate variable was set to reference it.

The filter licence was also set to the more specific lgpl21Plus.
---
 pkgs/by-name/ep/epson_201207w/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ep/epson_201207w/package.nix b/pkgs/by-name/ep/epson_201207w/package.nix
index c5fac4e37bf8..9c721fd29080 100644
--- a/pkgs/by-name/ep/epson_201207w/package.nix
+++ b/pkgs/by-name/ep/epson_201207w/package.nix
@@ -10,7 +10,8 @@
 }:
 
 let
-  version = "1.0.0";
+  version = "1.0.1";
+  filterVersion = "1.0.2";
 in
 stdenv.mkDerivation {
 
@@ -20,10 +21,10 @@ stdenv.mkDerivation {
   src = fetchurl {
     # NOTE: Don't forget to update the webarchive link too!
     urls = [
-      "https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-201207w-${version}-1lsb3.2.src.rpm"
-      "https://web.archive.org/web/https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-201207w-${version}-1lsb3.2.src.rpm"
+      "https://download3.ebz.epson.net/dsc/f/03/00/15/64/87/25d34a13841e5e95d80266e6fd8dfcdf67c95634/epson-inkjet-printer-201207w-1.0.1-1.src.rpm"
+      "https://web.archive.org/web/https://download3.ebz.epson.net/dsc/f/03/00/15/64/87/25d34a13841e5e95d80266e6fd8dfcdf67c95634/epson-inkjet-printer-201207w-1.0.1-1.src.rpm"
     ];
-    sha256 = "1ixnhn2dk83nh9v8sdivzgc2bm9z2phvsbx8bc6ainbjq6vn7lns";
+    sha256 = "0icbsd3m8ij1zm55q8vms81dxd79nf5m33i2g4knddljsfv7nxdc";
   };
 
   nativeBuildInputs = [
@@ -40,12 +41,12 @@ stdenv.mkDerivation {
   unpackPhase = ''
     rpmextract $src
     tar -zxf epson-inkjet-printer-201207w-${version}.tar.gz
-    tar -zxf epson-inkjet-printer-filter-${version}.tar.gz
+    tar -zxf epson-inkjet-printer-filter-${filterVersion}.tar.gz
     for ppd in epson-inkjet-printer-201207w-${version}/ppds/*; do
       substituteInPlace $ppd --replace "/opt/epson-inkjet-printer-201207w" "$out"
       substituteInPlace $ppd --replace "/cups/lib" "/lib/cups"
     done
-    cd epson-inkjet-printer-filter-${version}
+    cd epson-inkjet-printer-filter-${filterVersion}
   '';
 
   preConfigure = ''
@@ -86,7 +87,7 @@ stdenv.mkDerivation {
         };
     '';
     license = with licenses; [
-      lgpl21
+      lgpl21Plus
       epson
     ];
     maintainers = [ maintainers.romildo ];
