From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3.pkgs.breathe: Add missing dependency after update
Date: Fri, 03 May 2024 15:18:33 +0000
Message-ID: <308825.patch.d3a951dc588e@nixpkgs.nixlore.dev>
In-Reply-To: <308825@nixpkgs.nixlore.dev>
References: <308825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308825/commits/d3a951dc588e0d729bfbfecb8b5c434ba8ba1203
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    collected 3 items / 1 error
    ==================================== ERRORS ====================================
    ___________________ ERROR collecting tests/test_renderer.py ____________________
    ImportError while importing test module '/build/source/tests/test_renderer.py'.
    Hint: make sure your test modules/packages have valid Python names.
    Traceback:
    /nix/store/lpi16513bai8kg2bd841745vzk72475x-python3-3.11.9/lib/python3.11/importlib/__init__.py:126: in import_module
        return _bootstrap._gcd_import(name[level:], package, level)
    tests/test_renderer.py:18: in <module>
        from sphinx.testing.fixtures import (
    /nix/store/011i5by1fafwmksijc3xmpvp6ik66w07-python3.11-sphinx-7.3.7/lib/python3.11/site-packages/sphinx/testing/fixtures.py:14: in <module>
        from sphinx.testing.util import SphinxTestApp, SphinxTestAppWrapperForSkipBuilding
    /nix/store/011i5by1fafwmksijc3xmpvp6ik66w07-python3.11-sphinx-7.3.7/lib/python3.11/site-packages/sphinx/testing/util.py:14: in <module>
        from defusedxml.ElementTree import parse as xml_parse
    E   ModuleNotFoundError: No module named 'defusedxml'
    =========================== short test summary info ============================
    ERROR tests/test_renderer.py
    !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
    =============================== 1 error in 2.84s ===============================
---
 pkgs/development/python-modules/breathe/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/breathe/default.nix b/pkgs/development/python-modules/breathe/default.nix
index ca6c66261660..35bc0b698675 100644
--- a/pkgs/development/python-modules/breathe/default.nix
+++ b/pkgs/development/python-modules/breathe/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, defusedxml
 , docutils
 , fetchFromGitHub
 , fetchpatch
@@ -40,6 +41,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  checkInputs = [
+    defusedxml
+  ];
+
   pythonImportsCheck = [
     "breathe"
   ];
