From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] remove rundant abstraction
Date: Tue, 21 May 2024 14:08:16 +0000
Message-ID: <313408.patch.96aedfed8c0a@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/96aedfed8c0ab349dcfb3d6356c104ae2e1b5f04
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collect-data/default.nix                   | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
index 9efa228d7cb0..01d686a9e2a0 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/default.nix
@@ -20,18 +20,18 @@ let
         pypy = "PyPy";
       };
     in ''${cuteName.${python.implementation}} ${python.pythonVersion}'';
-  isPythonInterpreterName = name: (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
+  isPythonInterpreterName = name:
+    /* NB: Package names that don't follow the regular expression:
+      - `python-cosmopolitan` is not part of `pkgs.pythonInterpreters`.
+      - `_prebuilt` interpreters are used for bootstrapping internally.
+      - `python3Minimal` contains python packages, left behind conservatively.
+      - `rustpython` lacks `pythonVersion` and `implementation`.
+    */
+    (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
   aliasFilterWithExcludes = excludeList: name:
     isPythonInterpreterName name &&
     ! builtins.elem name excludeList;
 
-  /* NB: About pkNames that don't follow the regular expression:
-    - `python-cosmopolitan` is not part of `pkgs.pythonInterpreters`.
-    - `_prebuilt` interpreters are used for bootstrapping internally.
-    - `python3Minimal` contains python packages, left behind conservatively.
-    - `rustpython` lacks `pythonVersion` and `implementation`.
-  */
-  interpreterFilter = aliasFilterWithExcludes [];
   /* Collect Python interpreters from attrset `pkgs.pythonInterpreters`.
 
   The return type is an attrset with the following shape:
@@ -58,7 +58,7 @@ let
   interpreters =
     let
       interpreters' = filterAttrs
-        (name: _: interpreterFilter name)
+        (name: _: isPythonInterpreterName name)
         pkgs.pythonInterpreters;
     in
     mapAttrs'
