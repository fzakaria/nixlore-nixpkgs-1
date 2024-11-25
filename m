From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] epson-201401w: convert to fetchrpm
Date: Mon, 25 Nov 2024 23:30:20 +0000
Message-ID: <359152.patch.255791f186b5@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/255791f186b5c29e5e6ea68ee000260ed5ea476d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epson-201401w/package.nix | 25 ++++++++++++++---------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ep/epson-201401w/package.nix b/pkgs/by-name/ep/epson-201401w/package.nix
index cffa631cfe33..4e43bb2810b3 100644
--- a/pkgs/by-name/ep/epson-201401w/package.nix
+++ b/pkgs/by-name/ep/epson-201401w/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, rpmextract, autoreconfHook, file, libjpeg, cups }:
+{ lib, stdenv, fetchrpm, autoreconfHook, file, libjpeg, cups }:
 
 let
   version = "1.0.0";
@@ -7,31 +7,36 @@ in stdenv.mkDerivation {
   pname = "epson-201401w";
   inherit version;
 
-  src = fetchurl {
+  src = fetchrpm {
     # NOTE: Don't forget to update the webarchive link too!
     urls = [
       "https://download3.ebz.epson.net/dsc/f/03/00/03/45/41/92e9c9254f0ee4230a069545ba27ec2858a2c457/epson-inkjet-printer-201401w-1.0.0-1lsb3.2.src.rpm"
       "https://web.archive.org/web/20200725175832/https://download3.ebz.epson.net/dsc/f/03/00/03/45/41/92e9c9254f0ee4230a069545ba27ec2858a2c457/epson-inkjet-printer-201401w-1.0.0-1lsb3.2.src.rpm"
     ];
-    sha256 = "0c60m1sd59s4sda38dc5nniwa7dh1b0kv1maajr0x9d38gqlyk3x";
+    hash = "sha256-UvUC035D2ZHMCTulEeWjh1EkKMx6vj1gNpb5gOn6mEI=";
   };
-  patches = [ ./fixbuild.patch ];
 
-  nativeBuildInputs = [ rpmextract autoreconfHook file ];
+  prePatch = ''
+    pushd epson-inkjet-printer-filter-${filterVersion}
+  '';
 
-  buildInputs = [ libjpeg cups ];
+  patches = [ ./fixbuild.patch ];
+
+  postPatch = ''
+    popd
 
-  unpackPhase = ''
-    rpmextract $src
-    tar -zxf epson-inkjet-printer-201401w-${version}.tar.gz
-    tar -zxf epson-inkjet-printer-filter-${filterVersion}.tar.gz
     for ppd in epson-inkjet-printer-201401w-${version}/ppds/*; do
       substituteInPlace $ppd --replace "/opt/epson-inkjet-printer-201401w" "$out"
       substituteInPlace $ppd --replace "/cups/lib" "/lib/cups"
     done
+
     cd epson-inkjet-printer-filter-${filterVersion}
   '';
 
+  nativeBuildInputs = [ autoreconfHook file ];
+
+  buildInputs = [ libjpeg cups ];
+
   preConfigure = ''
     chmod +x configure
   '';
