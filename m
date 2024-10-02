From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpqxx: 7.7.5 -> 7.9.2
Date: Wed, 02 Oct 2024 14:40:11 +0000
Message-ID: <345941.patch.da563aa66ffd@nixpkgs.nixlore.dev>
In-Reply-To: <345941@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941/commits/da563aa66ffd717977e4f5fe039b2b1ca91cbe25
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/jtv/libpqxx/releases/tag/7.9.2

- split development output

- enable strictDeps

- exclude postgres server files (uses lib/dev output instead)

- migrate sha256 to hash

- meta: add downloadPage, changelog
---
 pkgs/by-name/li/libpqxx/package.nix | 43 ++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index 842be540a67f..a26199d4dae9 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -1,28 +1,51 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, python3 }:
+{
+  fetchFromGitHub,
+  lib,
+  postgresql,
+  python3,
+  stdenv,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libpqxx";
-  version = "7.7.5";
+  version = "7.9.2";
 
   src = fetchFromGitHub {
     owner = "jtv";
-    repo = pname;
+    repo = "libpqxx";
     rev = version;
-    sha256 = "sha256-mvGPMbk4b8NmPvzy5hS+Au69NtDGha8ONTEQf6I3VZE=";
+    hash = "sha256-I5e0iqXlZqDOMa1PlnrxpcKt1c2mbnSbVQrpi1Gh25o=";
   };
 
-  nativeBuildInputs = [ python3 ];
-  buildInputs = [ postgresql ];
+  outputs = [
+    "dev"
+    "out"
+  ];
 
-  preConfigure = ''
-    patchShebangs ./tools/splitconfig
+  postPatch = ''
+    patchShebangs ./tools/splitconfig.py
   '';
 
-  configureFlags = [ "--enable-shared --disable-documentation" ];
-  CXXFLAGS = [ "-std=c++17" ];
+  configureFlags = [
+    "--disable-documentation"
+    "--enable-shared"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    postgresql.dev
+    python3
+  ];
+
+  buildInputs = [
+    postgresql.lib
+  ];
 
   meta = {
     description = "C++ library to access PostgreSQL databases";
+    downloadPage = "https://github.com/jtv/libpqxx";
+    changelog = "https://github.com/jtv/libpqxx/releases/tag/${version}";
     homepage = "https://pqxx.org/development/libpqxx/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
