From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python312Packages.johnnycanencrypt: refactor
Date: Wed, 02 Oct 2024 14:48:49 +0000
Message-ID: <345945.patch.67779da02a24@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/67779da02a241ac9d618d1368b2ecc38eb63e674
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../johnnycanencrypt/default.nix              | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
index 0dc256119e9b..1704fc6b9a61 100644
--- a/pkgs/development/python-modules/johnnycanencrypt/default.nix
+++ b/pkgs/development/python-modules/johnnycanencrypt/default.nix
@@ -1,29 +1,31 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   buildPythonPackage,
-  rustPlatform,
-  pkg-config,
-  pcsclite,
-  nettle,
+  fetchFromGitHub,
   httpx,
+  libiconv,
+  nettle,
+  PCSC,
+  pcsclite,
+  pkg-config,
   pytestCheckHook,
   pythonOlder,
+  rustPlatform,
   vcrpy,
-  PCSC,
-  libiconv,
 }:
 
 buildPythonPackage rec {
   pname = "johnnycanencrypt";
   version = "0.15.0";
+  pyproject = true;
+
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "kushaldas";
     repo = "johnnycanencrypt";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-tbHW3x+vwFz0nqFGWvgxjhw8XH6/YKz1uagU339SZyk=";
   };
 
@@ -33,9 +35,11 @@ buildPythonPackage rec {
     hash = "sha256-vDlMdzZgmaRkviEk8IjIN+Q5x95gnpQiW5c8fT+dats=";
   };
 
-  format = "pyproject";
-
-  propagatedBuildInputs = [ httpx ];
+  build-system = with rustPlatform; [
+    bindgenHook
+    cargoSetupHook
+    maturinBuildHook
+  ];
 
   nativeBuildInputs =
     [ pkg-config ]
@@ -53,6 +57,8 @@ buildPythonPackage rec {
       libiconv
     ];
 
+  dependencies = [ httpx ];
+
   nativeCheckInputs = [
     pytestCheckHook
     vcrpy
@@ -66,9 +72,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "johnnycanencrypt" ];
 
   meta = with lib; {
+    description = "Python module for OpenPGP written in Rust";
     homepage = "https://github.com/kushaldas/johnnycanencrypt";
     changelog = "https://github.com/kushaldas/johnnycanencrypt/blob/v${version}/changelog.md";
-    description = "Python module for OpenPGP written in Rust";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ _0x4A6F ];
   };
