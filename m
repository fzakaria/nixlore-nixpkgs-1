From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python313Packages.wrapt: 1.16.0 > 1.17.0dev4
Date: Fri, 08 Nov 2024 22:48:19 +0000
Message-ID: <354627.patch.d2751a94792c@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/d2751a94792cf7ee8538b3dfee8a86e6362125d0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GrahamDumpleton/wrapt/compare/refs/tags/1.16.0...1.17.0dev4
---
 .../python-modules/wrapt/default.nix          | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/wrapt/default.nix b/pkgs/development/python-modules/wrapt/default.nix
index b4c636923b96..59af6a58b8ab 100644
--- a/pkgs/development/python-modules/wrapt/default.nix
+++ b/pkgs/development/python-modules/wrapt/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
   sphinxHook,
   sphinx-rtd-theme,
@@ -9,27 +10,30 @@
 
 buildPythonPackage rec {
   pname = "wrapt";
-  version = "1.16.0";
-  outputs = [
-    "out"
-    "doc"
-  ];
-  format = "setuptools";
+  version = "1.17.0dev4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GrahamDumpleton";
-    repo = pname;
+    repo = "wrapt";
     rev = "refs/tags/${version}";
-    hash = "sha256-lVpSriXSvRwAKX4iPOIBvJwhqhKjdrUdGaEG4QoTQyo=";
+    hash = "sha256-q2DYCzTWxGpuIa5v6cyDCTekXfDlFML4eo8J60YdCsc=";
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [ setuptools ];
 
   nativeBuildInputs = [
     sphinxHook
     sphinx-rtd-theme
   ];
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "wrapt" ];
 
   meta = with lib; {
