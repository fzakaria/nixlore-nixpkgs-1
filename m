From: "Syed Moiz Ur Rehman" <smrehman@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simple-term-menu: 1.6.4 -> 1.6.6
Date: Sun, 05 Jan 2025 16:43:51 +0000
Message-ID: <371182.patch.b7a9e7471647@nixpkgs.nixlore.dev>
In-Reply-To: <371182@nixpkgs.nixlore.dev>
References: <371182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371182/commits/b7a9e74716478f0617681fa865f3cc76dc6933ea
X-GitHub-Login: syedmoizurrehman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simple-term-menu/default.nix      | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/simple-term-menu/default.nix b/pkgs/development/python-modules/simple-term-menu/default.nix
index ea67d21d5adc..96409771ae3d 100644
--- a/pkgs/development/python-modules/simple-term-menu/default.nix
+++ b/pkgs/development/python-modules/simple-term-menu/default.nix
@@ -1,18 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "simple-term-menu";
-  version = "1.6.4";
+  version = "1.6.6";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-vpxdvY3xKkBLFM2Oldb8AtWMYOJVX2Xd3kF3fEh/s7k=";
+  src = fetchFromGitHub {
+    owner = "IngoMeyer441";
+    repo = "simple-term-menu";
+    tag = "v${version}";
+    hash = "sha256-nfMqtyUalt/d/wTyRUlu5x4Q349ARY8hDMi8Ui4cTI4=";
   };
 
   nativeBuildInputs = [ setuptools ];
