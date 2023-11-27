From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.vncdo: adjust inputs
Date: Mon, 27 Nov 2023 10:01:33 +0000
Message-ID: <270391.patch.6e85eedc651d@nixpkgs.nixlore.dev>
In-Reply-To: <270391@nixpkgs.nixlore.dev>
References: <270391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270391/commits/6e85eedc651d3654ab587d6046acb89691ecadf8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- refactor
---
 .../python-modules/vncdo/default.nix          | 40 ++++++++++++++-----
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/vncdo/default.nix b/pkgs/development/python-modules/vncdo/default.nix
index 5f27bba823c4..51b5abbe9ea2 100644
--- a/pkgs/development/python-modules/vncdo/default.nix
+++ b/pkgs/development/python-modules/vncdo/default.nix
@@ -1,39 +1,57 @@
-{ lib, fetchFromGitHub
-, buildPythonPackage, isPy27
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pexpect
 , pillow
+, pycryptodomex
+, pytestCheckHook
+, pythonOlder
+, pyvirtualdisplay
+, setuptools
 , twisted
-, pexpect
-, nose
-, ptyprocess
 }:
 
 buildPythonPackage rec {
   pname = "vncdo";
   version = "1.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "sibson";
     repo = "vncdotool";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-m8msWa8uUuDEjEUlXHCgYi0HFPKXLVXpXLyuQ3quNbA=";
+    hash = "sha256-m8msWa8uUuDEjEUlXHCgYi0HFPKXLVXpXLyuQ3quNbA=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     pillow
+    pycryptodomex
     twisted
+  ];
+
+  nativeCheckInputs = [
     pexpect
-    nose
-    ptyprocess
+    pytestCheckHook
+    pyvirtualdisplay
   ];
 
-  doCheck = !isPy27;
+  pythonImportsCheck = [
+    "vncdotool"
+  ];
 
   meta = with lib; {
+    description = "A command line VNC client and Python library";
     homepage = "https://github.com/sibson/vncdotool";
-    description = "A command line VNC client and python library";
+    changelog = "https://github.com/sibson/vncdotool/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ elitak ];
-    mainProgram = pname;
+    mainProgram = "vncdo";
     platforms = with platforms; linux ++ darwin;
   };
 }
