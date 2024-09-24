From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python27Packages.pytest: don't run tests
Date: Tue, 24 Sep 2024 17:43:01 +0000
Message-ID: <344257.patch.340e749ee30a@nixpkgs.nixlore.dev>
In-Reply-To: <344257@nixpkgs.nixlore.dev>
References: <344257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344257/commits/340e749ee30a82a314ea56693b1341e482621585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to cleanly drop Python 2 packages we first have to get rid of dependency cycles.
---
 .../python2-modules/pytest/default.nix        | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python2-modules/pytest/default.nix b/pkgs/development/python2-modules/pytest/default.nix
index 0edfd3039112..98bf8caa566f 100644
--- a/pkgs/development/python2-modules/pytest/default.nix
+++ b/pkgs/development/python2-modules/pytest/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildPythonPackage, pythonOlder, fetchPypi, attrs, hypothesis, py
+{ lib, buildPythonPackage, pythonOlder, fetchPypi, attrs, py
 , setuptools-scm, setuptools, six, pluggy, funcsigs, isPy3k, more-itertools
-, atomicwrites, mock, writeText, pathlib2, wcwidth, packaging, isPyPy
+, atomicwrites, writeText, pathlib2, wcwidth, packaging, isPyPy
 }:
 buildPythonPackage rec {
   version = "4.6.11";
@@ -16,25 +16,12 @@ buildPythonPackage rec {
       --replace "pluggy>=0.12,<1.0" "pluggy>=0.12,<2.0"
   '';
 
-  nativeCheckInputs = [ hypothesis mock ];
   buildInputs = [ setuptools-scm ];
   propagatedBuildInputs = [ attrs py setuptools six pluggy more-itertools atomicwrites wcwidth packaging ]
     ++ lib.optionals (!isPy3k) [ funcsigs ]
     ++ lib.optionals (pythonOlder "3.6") [ pathlib2 ];
 
-  doCheck = !isPyPy; # https://github.com/pytest-dev/pytest/issues/3460
-  checkPhase = ''
-    runHook preCheck
-
-    # don't test bash builtins
-    rm testing/test_argcomplete.py
-
-    # determinism - this test writes non deterministic bytecode
-    rm -rf testing/test_assertrewrite.py
-
-    PYTHONDONTWRITEBYTECODE=1 $out/bin/py.test -x testing/ -k "not test_collect_pyargs_with_testpaths"
-    runHook postCheck
-  '';
+  doCheck = false;
 
   # Remove .pytest_cache when using py.test in a Nix build
   setupHook = writeText "pytest-hook" ''
