From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.fastbencode: refactor
Date: Sat, 11 May 2024 09:22:58 +0000
Message-ID: <310797.patch.eb945009a2c3@nixpkgs.nixlore.dev>
In-Reply-To: <310797@nixpkgs.nixlore.dev>
References: <310797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310797/commits/eb945009a2c38bce25b04016c5992ef9a0c2b5f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastbencode/default.nix           | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastbencode/default.nix b/pkgs/development/python-modules/fastbencode/default.nix
index b2b1e8450f2f..4ca8604ca132 100644
--- a/pkgs/development/python-modules/fastbencode/default.nix
+++ b/pkgs/development/python-modules/fastbencode/default.nix
@@ -1,23 +1,28 @@
 { lib
 , buildPythonPackage
+, cython
 , fetchPypi
 , python
 , pythonOlder
-, cython
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "fastbencode";
   version = "0.3.1";
-  format = "setuptools";
+  pyproject  =true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-X+DLfRc2iRr2HSreQM6UiUHUbpCLFvU4P1XxJ4SNoZc=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeBuildInputs = [
     cython
   ];
@@ -33,6 +38,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Fast implementation of bencode";
     homepage = "https://github.com/breezy-team/fastbencode";
+    changelog = "https://github.com/breezy-team/fastbencode/releases/tag/v${version}";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ ];
   };
