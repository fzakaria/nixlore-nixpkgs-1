From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] libvisio: fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:28 +0000
Message-ID: <269060.patch.9c10c9d03c55@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/9c10c9d03c55c0e64e1a783a70cd93f1a6f1b4e4
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvisio/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/libvisio/default.nix b/pkgs/development/libraries/libvisio/default.nix
index b9856e90edc9..c28f573d8ef9 100644
--- a/pkgs/development/libraries/libvisio/default.nix
+++ b/pkgs/development/libraries/libvisio/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch
 , boost
 , libwpd
 , libwpg
@@ -26,6 +27,16 @@ stdenv.mkDerivation rec {
     sha256 = "0k7adcbbf27l7n453cca1m6s9yj6qvb5j6bsg2db09ybf3w8vbwg";
   };
 
+  patches = [
+    # Fix build with libxml2 2.12
+    # https://gerrit.libreoffice.org/c/libvisio/+/160542
+    (fetchpatch {
+      url = "https://gerrit.libreoffice.org/changes/libvisio~160542/revisions/2/patch?download";
+      decode = "base64 -d";
+      hash = "sha256-b7Ird68pHpMJg5K1rZfYcFSlMkGydjgiyzSLw+pzIis=";
+    })
+  ];
+
   strictDeps = true;
   nativeBuildInputs = [ pkg-config doxygen perl gperf ];
   buildInputs = [ boost libwpd libwpg zlib librevenge libxml2 icu cppunit ];
