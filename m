From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] apulse: nixfmt-rfc-style
Date: Fri, 04 Oct 2024 01:06:06 +0000
Message-ID: <346288.patch.24ebb1340963@nixpkgs.nixlore.dev>
In-Reply-To: <346288@nixpkgs.nixlore.dev>
References: <346288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346288/commits/24ebb1340963382748c5d2e412f57f643e92985a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apulse/package.nix | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ap/apulse/package.nix b/pkgs/by-name/ap/apulse/package.nix
index 00b53851b829..402df4e8e99a 100644
--- a/pkgs/by-name/ap/apulse/package.nix
+++ b/pkgs/by-name/ap/apulse/package.nix
@@ -1,8 +1,18 @@
-{ lib, stdenv, fetchFromGitHub, alsa-lib, cmake, pkg-config, glib
-, tracingSupport ? true, logToStderr ? true }:
-
-let oz = x: if x then "1" else "0"; in
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  cmake,
+  pkg-config,
+  glib,
+  tracingSupport ? true,
+  logToStderr ? true,
+}:
 
+let
+  oz = x: if x then "1" else "0";
+in
 stdenv.mkDerivation rec {
   pname = "apulse";
   version = "0.1.13";
@@ -14,9 +24,15 @@ stdenv.mkDerivation rec {
     sha256 = "1p6fh6ah5v3qz7dxhcsixx38bxg44ypbim4m03bxk3ls5i9xslmn";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
-  buildInputs = [ alsa-lib glib ];
+  buildInputs = [
+    alsa-lib
+    glib
+  ];
 
   cmakeFlags = [
     "-DWITH_TRACE=${oz tracingSupport}"
