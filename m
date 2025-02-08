From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.boxx: fix test discovery
Date: Sat, 08 Feb 2025 17:01:06 +0000
Message-ID: <380403.patch.46c8d0153b4e@nixpkgs.nixlore.dev>
In-Reply-To: <380403@nixpkgs.nixlore.dev>
References: <380403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380403/commits/46c8d0153b4eacc3252b7d8cc5adcbfafc9fc65e
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boxx/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/boxx/default.nix b/pkgs/development/python-modules/boxx/default.nix
index e0a49c0f6ba2..a973f64780d6 100644
--- a/pkgs/development/python-modules/boxx/default.nix
+++ b/pkgs/development/python-modules/boxx/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python,
-  xvfb-run,
   matplotlib,
   scikit-image,
   numpy,
@@ -41,15 +39,24 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    xvfb-run
     torch
     torchvision
   ];
 
   pythonImportsCheck = [ "boxx" ];
 
+  # The tests are just a bunch of files with code in them (yikes)
+  # intead of normal classes/functions representing test cases.
+  # Standard test discovery mechanisms in unittest/pytest complain
+  # that no tests were discovered, so we run the files manually.
   checkPhase = ''
-    xvfb-run ${python.interpreter} -m unittest
+    export MPLCONFIGDIR=$(mktemp -d)
+    TESTS=$(find test -type f -name '*.py' | sed 's|test/\([^.]*\).py|\1|g')
+    touch test/__init__.py
+    for test in $TESTS; do
+      echo "Running test "$test"..."
+      python -m test.$test
+    done
   '';
 
   meta = with lib; {
