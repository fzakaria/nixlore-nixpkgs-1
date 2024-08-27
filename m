From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] haka: apply nixfmt
Date: Tue, 27 Aug 2024 01:12:13 +0000
Message-ID: <337609.patch.f89d19db298b@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/f89d19db298b48a0f5d4a34e2838795fa91959a4
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/haka/default.nix | 40 ++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/haka/default.nix b/pkgs/tools/security/haka/default.nix
index a6e7d5512ac7..a7399ae99646 100644
--- a/pkgs/tools/security/haka/default.nix
+++ b/pkgs/tools/security/haka/default.nix
@@ -1,6 +1,22 @@
-{ lib, stdenv, fetchurl, cmake, swig4, wireshark, check, rsync, libpcap, gawk, libedit, pcre, nixosTests }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  swig4,
+  wireshark,
+  check,
+  rsync,
+  libpcap,
+  gawk,
+  libedit,
+  pcre,
+  nixosTests,
+}:
 
-let version = "0.3.0"; in
+let
+  version = "0.3.0";
+in
 
 stdenv.mkDerivation {
   pname = "haka";
@@ -22,15 +38,29 @@ stdenv.mkDerivation {
   '';
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ swig4 wireshark check rsync libpcap gawk libedit pcre ];
+  buildInputs = [
+    swig4
+    wireshark
+    check
+    rsync
+    libpcap
+    gawk
+    libedit
+    pcre
+  ];
 
-  passthru.tests = { inherit (nixosTests) haka; };
+  passthru.tests = {
+    inherit (nixosTests) haka;
+  };
 
   meta = {
     description = "Collection of tools that allows capturing TCP/IP packets and filtering them based on Lua policy files";
     homepage = "http://www.haka-security.org/";
     license = lib.licenses.mpl20;
     maintainers = [ lib.maintainers.tvestelind ];
-    platforms = [ "x86_64-linux" "i686-linux" ]; # fails on aarch64
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ]; # fails on aarch64
   };
 }
