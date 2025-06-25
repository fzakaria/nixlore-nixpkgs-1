From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wyoming-openwakeword: pin to python312
Date: Wed, 25 Jun 2025 01:16:50 +0000
Message-ID: <419745.patch.ccd3c42d7fc8@nixpkgs.nixlore.dev>
In-Reply-To: <419745@nixpkgs.nixlore.dev>
References: <419745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419745/commits/ccd3c42d7fc8bf7757fde3133ab37fa37792c034
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest tensorflow package is still not compatbile with python313.
---
 pkgs/by-name/wy/wyoming-openwakeword/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-openwakeword/package.nix b/pkgs/by-name/wy/wyoming-openwakeword/package.nix
index 3bd4d66c7431..63ae5ea9dc49 100644
--- a/pkgs/by-name/wy/wyoming-openwakeword/package.nix
+++ b/pkgs/by-name/wy/wyoming-openwakeword/package.nix
@@ -1,9 +1,14 @@
 {
   lib,
-  python3Packages,
+  python312Packages,
   fetchFromGitHub,
 }:
 
+let
+  # tensorflow-bin unsupported on Python 3.13
+  python3Packages = python312Packages;
+in
+
 python3Packages.buildPythonApplication rec {
   pname = "wyoming-openwakeword";
   version = "1.10.0";
@@ -16,7 +21,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-5suYJ+Z6ofVAysoCdHi5b5K0JTYaqeFZ32Cm76wC5LU=";
   };
 
-  nativeBuildInputs = with python3Packages; [
+  build-systems = with python3Packages; [
     setuptools
   ];
 
@@ -28,7 +33,7 @@ python3Packages.buildPythonApplication rec {
     "tflite-runtime-nightly"
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     tensorflow-bin
     wyoming
   ];
