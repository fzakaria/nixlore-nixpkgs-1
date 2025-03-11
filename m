From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.textual-autocomplete: 3.0.0a13 -> 4.0.0a0
Date: Tue, 11 Mar 2025 07:23:32 +0000
Message-ID: <388904.patch.dcb099a3c6a1@nixpkgs.nixlore.dev>
In-Reply-To: <388904@nixpkgs.nixlore.dev>
References: <388904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388904/commits/dcb099a3c6a1060cb161feec16c061c1b5f74e22
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-autocomplete/default.nix          | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
index c609a33b77b0..63e066c3999d 100644
--- a/pkgs/development/python-modules/textual-autocomplete/default.nix
+++ b/pkgs/development/python-modules/textual-autocomplete/default.nix
@@ -1,30 +1,29 @@
 {
   lib,
-  python3,
-  fetchFromGitHub,
+  buildPythonPackage,
+  fetchPypi,
   poetry-core,
   textual,
   typing-extensions,
   hatchling,
 }:
-python3.pkgs.buildPythonPackage rec {
-  pname = "textual_autocomplete";
-  version = "3.0.0a13";
+buildPythonPackage rec {
+  pname = "textual-autocomplete";
+  version = "4.0.0a0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "darrenburns";
-    repo = "textual-autocomplete";
-    rev = "2cb572bf5b1ea0554b396d0833dfb398cb45dc9b";
-    hash = "sha256-jfGYC3xDspwEr+KGApGB05VFuzluDe5S9a/Sjg5HtdI=";
+  src = fetchPypi {
+    pname = "textual_autocomplete";
+    inherit version;
+    hash = "sha256-wsjmgODvFgfbyqxW3jsH88JC8z0TZQOChLgics7wAHY=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
     hatchling
   ];
 
-  pythonRelaxDeps = true;
+  # pythonRelaxDeps = true;
 
   dependencies = [
     textual
@@ -36,6 +35,9 @@ python3.pkgs.buildPythonPackage rec {
     "typing_extensions"
   ];
 
+  # No tests in the Pypi archive
+  doCheck = false;
+
   meta = {
     description = "Python library that provides autocomplete capabilities to textual";
     homepage = "https://pypi.org/project/textual-autocomplete";
