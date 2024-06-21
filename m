From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] es: fix on new compilers
Date: Fri, 21 Jun 2024 05:55:24 +0000
Message-ID: <321437.patch.2ddf16dbfe88@nixpkgs.nixlore.dev>
In-Reply-To: <321437@nixpkgs.nixlore.dev>
References: <321437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321437/commits/2ddf16dbfe889d2cf8f3ae7e44cb7a5b7540946f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/es/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/es/default.nix b/pkgs/shells/es/default.nix
index b1f41c881d13..698cfc0c62a8 100644
--- a/pkgs/shells/es/default.nix
+++ b/pkgs/shells/es/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, readline, bison }:
+{ lib, stdenv, fetchpatch, fetchurl, readline, bison }:
 
 stdenv.mkDerivation rec {
 
@@ -17,6 +17,15 @@ stdenv.mkDerivation rec {
     sourceRoot=.
   '';
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/wryun/es-shell/pull/101
+      name = "new-compiler-issues.patch";
+      url = "https://github.com/wryun/es-shell/commit/1eafb5fc4be735e59c9a091cc30adbca8f86fd96.patch";
+      hash = "sha256-0CV1seEiH6PsUnq0akPLiRMy+kIb9qnAK7Ta4I47i60=";
+    })
+  ];
+
   strictDeps = true;
   nativeBuildInputs = [ bison ];
   buildInputs = [ readline ];
