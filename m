From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.tcolorpy: refactor
Date: Fri, 03 May 2024 06:18:51 +0000
Message-ID: <308724.patch.591e7cca4fed@nixpkgs.nixlore.dev>
In-Reply-To: <308724@nixpkgs.nixlore.dev>
References: <308724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308724/commits/591e7cca4fed5e44414e09d394027cd0a9256fa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tcolorpy/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tcolorpy/default.nix b/pkgs/development/python-modules/tcolorpy/default.nix
index 28b66c2dd51b..f807ca1bf08a 100644
--- a/pkgs/development/python-modules/tcolorpy/default.nix
+++ b/pkgs/development/python-modules/tcolorpy/default.nix
@@ -3,12 +3,14 @@
   fetchFromGitHub,
   lib,
   pytestCheckHook,
+  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "tcolorpy";
   version = "0.1.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thombashi";
@@ -17,6 +19,13 @@ buildPythonPackage rec {
     hash = "sha256-esucU+So1YKzkuMt6ICCrQ5SzQVv24lh12SE1Jl5Y/w=";
   };
 
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [ "tcolorpy" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
