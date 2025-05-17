From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python313Packages.charset-normalizer: 3.4.1 -> 3.4.2
Date: Sat, 17 May 2025 22:56:11 +0000
Message-ID: <408185.patch.c37ee23f31df@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/c37ee23f31df0c236bfd45d3479180e0b0e21e70
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Ousret/charset_normalizer/blob/3.4.2/CHANGELOG.md
---
 .../python-modules/charset-normalizer/default.nix        | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 7321c180eb07..284d86db8a04 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "charset-normalizer";
-  version = "3.4.1";
+  version = "3.4.2";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -22,14 +22,9 @@ buildPythonPackage rec {
     owner = "Ousret";
     repo = "charset_normalizer";
     tag = version;
-    hash = "sha256-z6XUXfNJ4+2Gq2O13MgF1D3j/bVBjgAG2wCWLaNgADE=";
+    hash = "sha256-PkFmNEMdp9duDCqMTKooOLAOCqHf3IjrGlr8jKYT2WE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "mypy>=1.4.1,<=1.14.0" mypy
-  '';
-
   build-system = [
     mypy
     setuptools
