From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.boltztrap2: fix build
Date: Sun, 01 Dec 2024 18:31:12 +0000
Message-ID: <360826.patch.c3caea70e820@nixpkgs.nixlore.dev>
In-Reply-To: <360826@nixpkgs.nixlore.dev>
References: <360826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360826/commits/c3caea70e82042e041d2360780c99bbe1b74f977
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ed3828ad715476649b39fc626f222c9b45a6115)
---
 .../python-modules/boltztrap2/default.nix           | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index 6ca2997257c9..9f8e737f2979 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -12,6 +12,7 @@
   cython,
   cmake,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
@@ -19,19 +20,23 @@ buildPythonPackage rec {
   version = "24.9.4";
 
   pyproject = true;
-  build-system = [ setuptools ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
-    pname = "BoltzTraP2";
+    pname = "boltztrap2";
     inherit version;
     hash = "sha256-BfGR7sY0E9r+RXA1fC9uy1GXC+EFV1RKOvMyvGcf+aE=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "USE_CYTHON = False" "USE_CYTHON = True"
+    substituteInPlace pyproject.toml \
+      --replace-fail "numpy>=2.0.0" "numpy"
   '';
 
   dontUseCmakeConfigure = true;
