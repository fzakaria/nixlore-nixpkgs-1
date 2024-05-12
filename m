From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.cgroup-utils: nose -> tests disabled
Date: Sun, 12 May 2024 19:45:26 +0000
Message-ID: <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
In-Reply-To: <311156@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156/commits/0e17d680717485e666d2697565a2296c8a24f6bf
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They require privilaged filesystem access(/proc), so they do not run in
Nix's sandbox.
---
 .../python-modules/cgroup-utils/default.nix   | 41 ++++++++++---------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
index 89b05b5f3408..46958d7f9bbc 100644
--- a/pkgs/development/python-modules/cgroup-utils/default.nix
+++ b/pkgs/development/python-modules/cgroup-utils/default.nix
@@ -2,38 +2,41 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pep8,
-  nose,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   version = "0.8";
-  format = "setuptools";
   pname = "cgroup-utils";
-
-  buildInputs = [
-    pep8
-    nose
-  ];
-  # Pep8 tests fail...
-  doCheck = false;
-
-  postPatch = ''
-    sed -i -e "/argparse/d" setup.py
-  '';
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peo3";
     repo = "cgroup-utils";
     rev = "v${version}";
-    sha256 = "0qnbn8cnq8m14s8s1hcv25xjd55dyb6yy54l5vc7sby5xzzp11fq";
+    hash = "sha256-2IVw/+/FL33YLpQU783yrZQmexGbwaCRJqEibBmyy2I=";
   };
 
-  meta = with lib; {
+  postPatch = ''
+    sed -i -e "/argparse/d" setup.py
+    substituteInPlace test_pep8.py --replace-fail \
+    'print message' 'print(message)'
+    rm test_pep8.py
+  '';
+
+  build-system = [ setuptools ];
+
+  # Importing causes it to check the /sys directory, which isn't allowed, and so
+  # tests fail. Therefore, tests can't be run.
+  doCheck = false;
+
+  pythonImportsCheck = [ "cgutils" ];
+
+  meta = {
     description = "Utility tools for control groups of Linux";
     mainProgram = "cgutil";
-    maintainers = with maintainers; [ layus ];
-    platforms = platforms.linux;
-    license = licenses.gpl2;
+    maintainers = with lib.maintainers; [ layus ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
   };
 }
