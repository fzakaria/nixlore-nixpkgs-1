From: "David Flores" <david.flores@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] formatting
Date: Fri, 11 Oct 2024 20:03:38 +0000
Message-ID: <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
In-Reply-To: <347979@nixpkgs.nixlore.dev>
References: <347979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347979/commits/2af25d1f40837a1d775c86dd9fb64d592d9ed088
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bustools/package.nix          | 20 +++++++++----------
 pkgs/by-name/mu/multiqc/package.nix           | 18 ++++++++---------
 .../python-modules/spectra/default.nix        | 12 +++++------
 3 files changed, 24 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/bu/bustools/package.nix b/pkgs/by-name/bu/bustools/package.nix
index c5b777073078..39ebb9bf74fb 100644
--- a/pkgs/by-name/bu/bustools/package.nix
+++ b/pkgs/by-name/bu/bustools/package.nix
@@ -1,11 +1,11 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  zlib,
-  testers,
-  bustools,
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, zlib
+, testers
+, bustools
+,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "BUStools";
     repo = "bustools";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     sha256 = "sha256-chdHwwnhHFGJLu4KZmFJp3SZ26GFnbelm3Qz0yeKoBs=";
   };
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    description = "bustools is a program for manipulating BUS files for single cell RNA-Seq datasets";
+    description = "Program for manipulating BUS files for single cell RNA-Seq datasets";
     longDescription = ''
       bustools is a program for manipulating BUS files for single cell RNA-Seq datasets. It can be used to error correct barcodes, collapse UMIs, produce gene count or transcript compatibility count matrices, and is useful for many other tasks. It is also part of the kallisto | bustools workflow for pre-processing single-cell RNA-seq data.
     '';
diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
index 6b39d5a272de..641edfb6f168 100644
--- a/pkgs/by-name/mu/multiqc/package.nix
+++ b/pkgs/by-name/mu/multiqc/package.nix
@@ -1,10 +1,10 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
-, procps
-, testers
-, multiqc
-,
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  procps,
+  testers,
+  multiqc,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -99,9 +99,7 @@ python3Packages.buildPythonApplication rec {
     pygithub
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = multiqc;
-  };
+  passthru.tests.version = testers.testVersion { package = multiqc; };
 
   meta = {
     description = "Aggregate bioinformatics results across many samples into a single report";
diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
index db6f3b32dd3f..3bcf5547e742 100644
--- a/pkgs/development/python-modules/spectra/default.nix
+++ b/pkgs/development/python-modules/spectra/default.nix
@@ -1,9 +1,9 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, setuptools
-, colormath
-,
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  colormath,
 }:
 
 buildPythonPackage rec {
