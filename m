From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xml-security-c: retired from Apache
Date: Thu, 08 Aug 2024 15:31:06 +0000
Message-ID: <333249.patch.abb863c3ccd0@nixpkgs.nixlore.dev>
In-Reply-To: <333249@nixpkgs.nixlore.dev>
References: <333249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333249/commits/abb863c3ccd003914f1ee90125d01d0bb59943b3
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As announced in https://lists.apache.org/thread/po2gocnw4gtf4boy5mmjb54g62qhbrl9
---
 .../libraries/xml-security-c/default.nix      | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/xml-security-c/default.nix b/pkgs/development/libraries/xml-security-c/default.nix
index c9e4c5874aef..d76b2031aa3f 100644
--- a/pkgs/development/libraries/xml-security-c/default.nix
+++ b/pkgs/development/libraries/xml-security-c/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
+  autoreconfHook,
   pkg-config,
   xalanc,
   xercesc,
@@ -16,9 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xml-security-c";
   version = "2.0.4";
 
-  src = fetchurl {
-    url = "mirror://apache/santuario/c-library/xml-security-c-${finalAttrs.version}.tar.gz";
-    hash = "sha256-p42mcg9sK6FBANJCYTHg0z6sWi26XMEb3QSXS364kAM=";
+  src = fetchgit {
+    url = "https://git.shibboleth.net/git/cpp-xml-security";
+    rev = finalAttrs.version;
+    hash = "sha256-60A6LqUUGmoZMmIvhuZWjrZl6utp7WLhPe738oNd/AA=";
   };
 
   configureFlags = [
@@ -27,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-xalan"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
 
   buildInputs =
     [
@@ -42,9 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   meta = {
-    homepage = "https://santuario.apache.org/";
+    homepage = "https://shibboleth.atlassian.net/wiki/spaces/DEV/pages/3726671873/Santuario";
     description = "C++ Implementation of W3C security standards for XML";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.jagajaga ];
   };
