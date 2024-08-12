From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] python311Packages.markdown-macros: modernize
Date: Mon, 12 Aug 2024 00:50:09 +0000
Message-ID: <334019.patch.2571cbf3bac3@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/2571cbf3bac3cf85d080b28384b0de6ab70d2fa7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/markdown-macros/default.nix           | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/markdown-macros/default.nix b/pkgs/development/python-modules/markdown-macros/default.nix
index cc524efb5aa1..aad691159b69 100644
--- a/pkgs/development/python-modules/markdown-macros/default.nix
+++ b/pkgs/development/python-modules/markdown-macros/default.nix
@@ -3,13 +3,14 @@
   buildPythonPackage,
   fetchPypi,
   fetchpatch,
+  setuptools,
   markdown,
 }:
 
 buildPythonPackage rec {
   pname = "markdown-macros";
   version = "0.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -27,10 +28,12 @@ buildPythonPackage rec {
   ];
 
   prePatch = ''
-    substituteInPlace setup.py --replace "distribute" "setuptools"
+    substituteInPlace setup.py --replace-fail "distribute" "setuptools"
   '';
 
-  propagatedBuildInputs = [ markdown ];
+  build-system = [ setuptools ];
+
+  dependencies = [ markdown ];
 
   doCheck = false;
 
