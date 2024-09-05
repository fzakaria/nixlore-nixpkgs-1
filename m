From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gn: backport LFS64 cleanup
Date: Thu, 05 Sep 2024 13:13:32 +0000
Message-ID: <339794.patch.3f8e8ce64568@nixpkgs.nixlore.dev>
In-Reply-To: <339794@nixpkgs.nixlore.dev>
References: <339794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339794/commits/3f8e8ce645689042a924156c783f2cd9ec3864c0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to build with musl 1.2.4 and later.
---
 pkgs/development/tools/build-managers/gn/generic.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gn/generic.nix b/pkgs/development/tools/build-managers/gn/generic.nix
index fe74486ccfaa..d5e043aa3b85 100644
--- a/pkgs/development/tools/build-managers/gn/generic.nix
+++ b/pkgs/development/tools/build-managers/gn/generic.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchgit, cctools, darwin, writeText
+{ stdenv, lib, fetchgit, fetchpatch, cctools, darwin, writeText
 , ninja, python3
 , ...
 }:
@@ -27,6 +27,15 @@ in stdenv.mkDerivation {
     inherit rev sha256;
   };
 
+  patches = [
+    (fetchpatch {
+      name = "LFS64.patch";
+      url = "https://gn.googlesource.com/gn/+/b5ff50936a726ff3c8d4dfe2a0ae120e6ce1350d%5E%21/?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-/kh8t/Ip1EG2OIhydS//st/C80KJ4P31vGx7j8QpFh0=";
+    })
+  ];
+
   nativeBuildInputs = [ ninja python3 ];
   buildInputs = lib.optionals stdenv.isDarwin (with darwin; with apple_sdk.frameworks; [
     libobjc
