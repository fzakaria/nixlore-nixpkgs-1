From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] epson-201106w: convert to fetchrpm
Date: Mon, 25 Nov 2024 23:30:19 +0000
Message-ID: <359152.patch.01a1821c138c@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/01a1821c138c3c76f650fbdadfc1e539be901813
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epson-201106w/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ep/epson-201106w/package.nix b/pkgs/by-name/ep/epson-201106w/package.nix
index a5a32644c3a5..64e18120c0f4 100644
--- a/pkgs/by-name/ep/epson-201106w/package.nix
+++ b/pkgs/by-name/ep/epson-201106w/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, rpmextract, autoreconfHook, file, libjpeg, cups }:
+{ lib, stdenv, fetchrpm, autoreconfHook, file, libjpeg, cups }:
 
 let
   version = "1.0.1";
@@ -9,28 +9,25 @@ in
     pname = "epson-201106w";
     inherit version;
 
-    src = fetchurl {
+    src = fetchrpm {
       # NOTE: Don't forget to update the webarchive link too!
       urls = [
         "https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-201106w-${version}-1lsb3.2.src.rpm"
         "https://web.archive.org/web/https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-201106w-${version}-1lsb3.2.src.rpm"
       ];
-
-      sha256 = "1yig1xrh1ikblbp7sx706n5nnc237wy4mbch23ymy6akbgqg4aig";
+      hash = "sha256-DxMQ25Aj7F9kO+Mzw3wMIAscVsw3WLClKsAl2w2ditI=";
     };
 
-    nativeBuildInputs = [ rpmextract autoreconfHook file ];
+    nativeBuildInputs = [ autoreconfHook file ];
 
     buildInputs = [ libjpeg cups ];
 
-    unpackPhase = ''
-      rpmextract $src
-      tar -zxf epson-inkjet-printer-201106w-${version}.tar.gz
-      tar -zxf epson-inkjet-printer-filter-${filterVersion}.tar.gz
+    postPatch = ''
       for ppd in epson-inkjet-printer-201106w-${version}/ppds/*; do
         substituteInPlace $ppd --replace "/opt/epson-inkjet-printer-201106w" "$out"
         substituteInPlace $ppd --replace "/cups/lib" "/lib/cups"
       done
+
       cd epson-inkjet-printer-filter-${filterVersion}
     '';
 
