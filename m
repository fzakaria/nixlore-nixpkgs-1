From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] Use GitHub/Codeberg repositories instead of pypi
Date: Sat, 14 Dec 2024 05:03:43 +0000
Message-ID: <365111.patch.dcb4eddc3519@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/dcb4eddc351990bb889818885b62a46a70ec57b3
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inflate64/default.nix            | 13 ++++++++-----
 .../python-modules/multivolumefile/default.nix      | 11 +++++++----
 pkgs/development/python-modules/py7zr/default.nix   | 11 ++++++-----
 pkgs/development/python-modules/pybcj/default.nix   | 13 ++++++++-----
 pkgs/development/python-modules/pyppmd/default.nix  | 13 ++++++++-----
 5 files changed, 37 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
index eb2dee07d893..7d2a29e0c6d9 100644
--- a/pkgs/development/python-modules/inflate64/default.nix
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitea,
   lib,
   setuptools,
   setuptools-scm,
@@ -8,13 +8,16 @@
 
 buildPythonPackage rec {
   pname = "inflate64";
-  version = "1.0.0";
+  version = "1.0.1";
 
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-MniCe4A88Aah3yUfPhM3TH0m23eeWjMynMEXibgEvC0=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "miurahr";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-deFx8NMbGLP51CdNvmZ25LQ5FLPBb1PB3QhGhIfTMfc=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
index 40c50c3e629b..c0876fd1f60a 100644
--- a/pkgs/development/python-modules/multivolumefile/default.nix
+++ b/pkgs/development/python-modules/multivolumefile/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitea,
   lib,
   setuptools,
   setuptools-scm,
@@ -12,9 +12,12 @@ buildPythonPackage rec {
 
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-oGSNCq+8luWRmNXBfprK1+tTGr6lEDXQjOgGDcrXCdY=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "miurahr";
+    repo = "multivolume";
+    rev = "v${version}";
+    hash = "sha256-7gjfF7biQZOcph2dfwi2ouDn/uIYik/KBQ0k6u5Ne+Q=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index 7f968076b488..ae114eeedb83 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -1,7 +1,7 @@
 {
   brotli,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   inflate64,
   lib,
   multivolumefile,
@@ -18,12 +18,13 @@
 buildPythonPackage rec {
   pname = "py7zr";
   version = "0.22.0";
-
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-xseupZE1NRhAA7c5OEkPmk2EGFmOUz+cqZHTuORaE54=";
+  src = fetchFromGitHub {
+    owner = "miurahr";
+    repo = pname;
+    tag = version;
+    hash = "sha256-YR2cuHZWwqrytidAMbNvRV1/N4UZG8AMMmzcTcG9FvY=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
index 4bdea24eec46..919a59c779c3 100644
--- a/pkgs/development/python-modules/pybcj/default.nix
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitea,
   lib,
   setuptools,
   setuptools-scm,
@@ -8,13 +8,16 @@
 
 buildPythonPackage rec {
   pname = "pybcj";
-  version = "1.0.2";
+  version = "1.0.3";
 
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-x/W+9/R3I8U0ION3vGTSVThDvui8rF8K0HarFSR4ABg=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "miurahr";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-ExSt7E7ZaVEa0NwAQHU0fOaXJW9jYmEUUy/1iUilGz8=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
index c7707594583c..00ce406d3ef5 100644
--- a/pkgs/development/python-modules/pyppmd/default.nix
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitea,
   lib,
   setuptools,
   setuptools-scm,
@@ -8,13 +8,16 @@
 
 buildPythonPackage rec {
   pname = "pyppmd";
-  version = "1.1.0";
+  version = "1.1.1";
 
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-HTjOLkt+uEtTvIpSOAuU9mumw5MouIALMMK1vzFpOXM=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "miurahr";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-0t1vyVMtmhb38C2teJ/Lq7dx4usm4Bzx+k7Zalf/nXE=";
   };
 
   build-system = [
