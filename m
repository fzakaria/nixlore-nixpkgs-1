From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pljava: nixfmt
Date: Sun, 03 Nov 2024 23:11:44 +0000
Message-ID: <353530.patch.0a6116c84465@nixpkgs.nixlore.dev>
In-Reply-To: <353530@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530/commits/0a6116c844655fda00c728eb118b54f708872bfd
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pljava.nix | 34 +++++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
index 7c4a3596fbc8..7359676c016f 100644
--- a/pkgs/servers/sql/postgresql/ext/pljava.nix
+++ b/pkgs/servers/sql/postgresql/ext/pljava.nix
@@ -1,4 +1,17 @@
-{ stdenv, lib, fetchFromGitHub, openssl, openjdk, maven, postgresql, libkrb5, makeWrapper, gcc, pkg-config, which }:
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  openssl,
+  openjdk,
+  maven,
+  postgresql,
+  libkrb5,
+  makeWrapper,
+  gcc,
+  pkg-config,
+  which,
+}:
 
 maven.buildMavenPackage rec {
   pname = "pljava";
@@ -17,9 +30,22 @@ maven.buildMavenPackage rec {
 
   mvnHash = "sha256-lcxRduh/nKcPL6YQIVTsNH0L4ga0LgJpQKgX5IPkRzs=";
 
-  nativeBuildInputs = [ makeWrapper maven openjdk postgresql openssl postgresql gcc libkrb5 pkg-config ];
+  nativeBuildInputs = [
+    makeWrapper
+    maven
+    openjdk
+    postgresql
+    openssl
+    postgresql
+    gcc
+    libkrb5
+    pkg-config
+  ];
 
-  buildInputs = [ stdenv.cc.cc.lib which];
+  buildInputs = [
+    stdenv.cc.cc.lib
+    which
+  ];
 
   buildPhase = ''
     export PATH=$(lib.makeBinPath [ postgresql ]):$PATH
@@ -47,7 +73,7 @@ maven.buildMavenPackage rec {
 
   meta = with lib; {
     description = "PL/Java extension for PostgreSQL";
-    homepage = https://github.com/tada/pljava;
+    homepage = "https://github.com/tada/pljava";
     license = licenses.bsd3;
     platforms = postgresql.meta.platforms;
     maintainers = [ maintainers.samrose ];
