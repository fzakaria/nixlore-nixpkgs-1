From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openwsman: 2.7.2 -> 2.8.1
Date: Wed, 12 Mar 2025 21:17:03 +0000
Message-ID: <389361.patch.cd07925c7eb9@nixpkgs.nixlore.dev>
In-Reply-To: <389361@nixpkgs.nixlore.dev>
References: <389361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389361/commits/cd07925c7eb952b4bc333282770b9966f7358729
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openwsman/package.nix | 47 ++++++++++++++++++---------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/openwsman/package.nix b/pkgs/by-name/op/openwsman/package.nix
index a12abd5db557..ebb2cd200ea9 100644
--- a/pkgs/by-name/op/openwsman/package.nix
+++ b/pkgs/by-name/op/openwsman/package.nix
@@ -1,20 +1,37 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
-, curl, libxml2, pam, sblim-sfcc }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  curl,
+  libxml2,
+  pam,
+  sblim-sfcc,
+}:
 
 stdenv.mkDerivation rec {
   pname = "openwsman";
-  version = "2.7.2";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
-    owner  = "Openwsman";
-    repo   = "openwsman";
-    rev    = "v${version}";
-    sha256 = "sha256-CH2pqWs64Dznim3IljmsthKEQfACVlaAKQ/07MgryHo=";
+    owner = "Openwsman";
+    repo = "openwsman";
+    tag = "v${version}";
+    hash = "sha256-jXsnjnYZ2UiEj3sJDhMuWlopIECKLraqgIV4evw5Tbw=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
-  buildInputs = [ curl libxml2 pam sblim-sfcc ];
+  buildInputs = [
+    curl
+    libxml2
+    pam
+    sblim-sfcc
+  ];
 
   cmakeFlags = [
     "-DCMAKE_BUILD_RUBY_GEM=no"
@@ -28,12 +45,12 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-more-warnings" ];
 
-  meta = with lib; {
-    description  = "Openwsman server implementation and client API with bindings";
+  meta = {
+    description = "Openwsman server implementation and client API with bindings";
     downloadPage = "https://github.com/Openwsman/openwsman/releases";
-    homepage     = "https://openwsman.github.io";
-    license      = licenses.bsd3;
-    maintainers  = with maintainers; [ deepfire ];
-    platforms    = platforms.linux; # PAM is not available on Darwin
+    homepage = "https://openwsman.github.io";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ deepfire ];
+    platforms = lib.platforms.linux; # PAM is not available on Darwin
   };
 }
