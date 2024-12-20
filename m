From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-unstable: b7b64d959f -> 59575c19d8
Date: Fri, 20 Dec 2024 16:36:14 +0000
Message-ID: <335314.c2557353578@nixpkgs.nixlore.dev>
In-Reply-To: <335314@nixpkgs.nixlore.dev>
References: <335314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335314#issuecomment-2557353578
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. I just tried this update on staging-next and it doesn't build there.
Unfortunately the latest upstream version:
```diff
diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index cf21081d149c..09d7ae37247b 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -47,6 +47,8 @@
 , libngspice
 , valgrind
 , protobuf
+, nng
+, mbedtls
 
 , stable
 , testing
@@ -188,6 +190,8 @@ stdenv.mkDerivation rec {
     unixODBC
     libdeflate
     opencascade-occt
+    nng
+    mbedtls
   ]
   ++ optional needsProtobuf protobuf
   ++ optional (withScripting) wxPython
diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index 983f8815000d..a4ed6a433700 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -47,23 +47,23 @@
   };
   "kicad-unstable" = {
     kicadVersion = {
-      version =			"2024-09-09";
+      version =			"2024-12-20";
       src = {
-        rev =			"59575c19d87b6bc01344844bcab4ac1718585b7c";
-        sha256 =		"sha256-ahKL56wJUxwH6rAbhmNwXNKGWA0mqcdpa9W7mBpjgjY=";
+        rev =			"3a7aa7b6601b7ba3325abc3e978576953e380ff4";
+        sha256 =		"04xz2gbdwr374zpzlmrswrf438lhqqba1w3b11fyrpsqsflr4is5";
       };
     };
     libVersion = {
-      version =			"2024-09-09";
+      version =			"2024-12-20";
       libSources = {
-        symbols.rev =		"f34ca0fe4d703626a2e548d587ebcb49dbf1cf6a";
-        symbols.sha256 =	"sha256-zv7aZWMeiy/NiqpsxnitPp1GR93DPpo7uFSt5xB5aIs=";
-        templates.rev =		"b65257c57a6222d67db23a6d2b205600e3bf4c9a";
-        templates.sha256 =	"sha256-6jNq2ZCeEDPwRGY1Av9crTu72rqYIom+EjDJPWbmLQ4=";
-        footprints.rev =	"70c89e2a017e52de1a86c23a6c6799da232d3033";
-        footprints.sha256 =	"sha256-3N6cyDyYQrBcbBfjIfnXSpD6xQTDBY/6nkdMN/Ty4Hg=";
-        packages3d.rev =	"eef24e75adc1d7a09e987b00fee9967b29aedd2e";
-        packages3d.sha256 =	"sha256-UVVggKKvHIkkiZdKTdvYW3tCC5nzSgtW5qB/MzZm0Q8=";
+        symbols.rev =		"41b48e1d82a6d25a19140c064c23f2dc18a23e66";
+        symbols.sha256 =	"0z5hxr2w3jddfskavvmzhb8sik6rbf2q4w489yrr3c4phnlbp513";
+        templates.rev =		"5b7c6099d9b6676c95ca336ce46c16da4da7e0bb";
+        templates.sha256 =	"1vpfh7ihi00c2cjla24a2dm4cwlrklivbig5zihrylj3185p01cr";
+        footprints.rev =	"03ed358c5a274aec3c90121bbc9e03fb571ce57e";
+        footprints.sha256 =	"1vmhxc1bm456dl74b5q7w5skg5g168k3zbgx2v51ifa2k3lcv30d";
+        packages3d.rev =	"90551c40514433d1c50ad60603ae0c9099bbd8e7";
+        packages3d.sha256 =	"035xf7lny8gis334p6vvyixib04klbla81glnl8hvz8h608bg1ws";
       };
     };
   };
```
results in an error about mbedtls:
```
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_ssl_handshake'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_ssl_conf_dbg'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_ssl_set_hostname'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_ssl_free'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_ssl_conf_psk'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_ssl_close_notify'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_x509_crl_init'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_ssl_get_peer_cert'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `mbedtls_ssl_config_init'
/nix/store/ig90vk880c1pyqb3gijx889n6n8776ql-binutils-2.43.1/bin/ld: ../common/libkicommon.so.8.99.0: undefined reference to `psa_crypto_init'
```
