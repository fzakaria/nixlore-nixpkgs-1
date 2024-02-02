From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openh264: refactor
Date: Fri, 02 Feb 2024 13:11:40 +0000
Message-ID: <285797.patch.472b03cf5627@nixpkgs.nixlore.dev>
In-Reply-To: <285797@nixpkgs.nixlore.dev>
References: <285797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285797/commits/472b03cf562796c59922572c0da783da6a9d880c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs design pattern
- set CC and CXX makeFlags
- meta.changelog
- adopt by AndersonTorres
---
 pkgs/by-name/op/openh264/package.nix | 46 +++++++++++++++++++---------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index c250b31ecd71..e304d1e60b28 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -1,33 +1,51 @@
-{ lib, stdenv, fetchFromGitHub, nasm, windows }:
-
-stdenv.mkDerivation rec {
+{ lib
+, fetchFromGitHub
+, nasm
+, stdenv
+, windows
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "openh264";
   version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "cisco";
-    repo = pname;
-    rev = "v${version}";
+    repo = "openh264";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-vPVHXATsSWmqKOAj09WRR5jCi2NU2lq0j4K15KBzARY=";
   };
 
-  nativeBuildInputs = [ nasm ];
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [
+    nasm
+  ];
 
-  buildInputs = lib.optional stdenv.hostPlatform.isWindows windows.pthreads;
+  buildInputs = lib.optionals stdenv.hostPlatform.isWindows [
+    windows.pthreads
+  ];
 
+  # TODO: refine ARCH and OS
   makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
     "PREFIX=${placeholder "out"}"
     "ARCH=${stdenv.hostPlatform.linuxArch}"
-  ] ++ lib.optional stdenv.hostPlatform.isWindows "OS=mingw_nt";
+  ] ++ lib.optionals stdenv.hostPlatform.isWindows [ "OS=mingw_nt" ];
 
   enableParallelBuilding = true;
 
-  hardeningDisable = lib.optional stdenv.hostPlatform.isWindows "stackprotector";
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isWindows [
+    "stackprotector"
+  ];
 
-  meta = with lib; {
-    description = "A codec library which supports H.264 encoding and decoding";
+  meta = {
     homepage = "https://www.openh264.org";
-    license = licenses.bsd2;
-    platforms = platforms.unix;
+    description = "A codec library which supports H.264 encoding and decoding";
+    changelog = "https://github.com/cisco/openh264/releases/tag/${finalAttrs.src.rev}";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
-}
+})
