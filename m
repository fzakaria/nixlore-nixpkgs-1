From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.pysls: Fix build
Date: Fri, 14 Mar 2025 23:48:08 +0000
Message-ID: <389972.patch.1dc342857d9b@nixpkgs.nixlore.dev>
In-Reply-To: <389972@nixpkgs.nixlore.dev>
References: <389972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389972/commits/1dc342857d9b25aecabce82f72bcca54d90e4ab7
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in 1b1147e968f9c6154d54de4d21288c08e813d67b / #375144
---
 pkgs/development/python-modules/pylsl/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylsl/default.nix b/pkgs/development/python-modules/pylsl/default.nix
index 249aebd5cda1..ae0fb4a4f48e 100644
--- a/pkgs/development/python-modules/pylsl/default.nix
+++ b/pkgs/development/python-modules/pylsl/default.nix
@@ -3,7 +3,9 @@
   liblsl,
   fetchFromGitHub,
   buildPythonPackage,
+  numpy,
   setuptools,
+  setuptools-scm,
   wheel,
 }:
 
@@ -20,16 +22,20 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    substituteInPlace pylsl/pylsl.py \
+    substituteInPlace src/pylsl/lib/__init__.py \
       --replace "def find_liblsl_libraries(verbose=False):" "$(echo -e "def find_liblsl_libraries(verbose=False):\n    yield '${liblsl}/lib/liblsl.so'")"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
+    setuptools-scm
     wheel
   ];
 
-  buildImputs = [ liblsl ];
+  dependencies = [
+    liblsl
+    numpy
+  ];
 
   pythonImportsCheck = [ "pylsl" ];
 
