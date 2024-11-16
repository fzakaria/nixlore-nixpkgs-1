From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libpqxx: nixfmt
Date: Sat, 16 Nov 2024 09:15:56 +0000
Message-ID: <356414.patch.c0ea1836e0da@nixpkgs.nixlore.dev>
In-Reply-To: <356414@nixpkgs.nixlore.dev>
References: <356414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356414/commits/c0ea1836e0daa07ad04f36f02f6241543ae1cf85
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: superherointj <5861043+superherointj@users.noreply.github.com>
---
 pkgs/by-name/li/libpqxx/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index 842be540a67f..018eb401bb3e 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, python3 }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  postgresql,
+  python3,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libpqxx";
@@ -11,15 +17,24 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-mvGPMbk4b8NmPvzy5hS+Au69NtDGha8ONTEQf6I3VZE=";
   };
 
-  nativeBuildInputs = [ python3 ];
-  buildInputs = [ postgresql ];
+  nativeBuildInputs = [
+    python3
+  ];
+
+  buildInputs = [
+    postgresql
+  ];
 
   preConfigure = ''
     patchShebangs ./tools/splitconfig
   '';
 
-  configureFlags = [ "--enable-shared --disable-documentation" ];
-  CXXFLAGS = [ "-std=c++17" ];
+  configureFlags = [
+    "--enable-shared --disable-documentation"
+  ];
+  CXXFLAGS = [
+    "-std=c++17"
+  ];
 
   meta = {
     description = "C++ library to access PostgreSQL databases";
