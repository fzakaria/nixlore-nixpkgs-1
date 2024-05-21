From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] simplify name matching
Date: Tue, 21 May 2024 14:08:11 +0000
Message-ID: <313408.patch.e8a751939ca4@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/e8a751939ca41690f5be8884c7176e129764bca1
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collect-data/nix/filters.nix              | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix b/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix
index acdc17a543b9..7c635221d2a3 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix
@@ -1,20 +1,10 @@
-# `attrname` must follow the regex `r"(pypy|python)(\d*)"` (Python flavor)
 { lib }:
-let
-  aliasFilterWithExcludes = excludeList: attrname:
-    let
-      inherit (lib.strings) removePrefix toIntBase10;
-      # It's faster to prepend a 0 and call `toIntBase10` than to check if the suffix is ""
-      nameSuffix = "0" + (removePrefix "python" (removePrefix "pypy" attrname));
-    in
-      ((lib.strings.hasPrefix "python" attrname) || (lib.strings.hasPrefix "pypy" attrname)) &&
-      # If the suffix contains more than an int number, then it isn't an interpreter alias
-      (builtins.tryEval(toIntBase10 nameSuffix)).success &&
-      # Aliases are not part of the `pkgs.pythonInterpreters` attrs
-      ! builtins.elem attrname excludeList;
+rec {
+  isPythonInterpreterName = name: (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
 
-in {
-  inherit aliasFilterWithExcludes;
+  aliasFilterWithExcludes = excludeList: name:
+    isPythonInterpreterName name &&
+    ! builtins.elem name excludeList;
 
   /* NB: About pkNames that don't follow the regular expression:
     - `python-cosmopolitan` is not part of `pkgs.pythonInterpreters`.
