From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pytestCheckHook: use separate expand-glob.py in pytest-check-hook-resources
Date: Wed, 18 Jun 2025 13:02:35 +0000
Message-ID: <417836.patch.aaf9ac8a8142@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836/commits/aaf9ac8a8142bbc411fa7fedf8cf9dff1fd35edc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     |  1 +
 .../expand-glob.py                            | 19 +++++++++++++++
 .../python/hooks/pytest-check-hook.sh         | 24 ++-----------------
 3 files changed, 22 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/pytest-check-hook-resources/expand-glob.py

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 1683561d4ec5..3e725bb134c1 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -175,6 +175,7 @@ in
       propagatedBuildInputs = [ pytest ];
       substitutions = {
         inherit pythonCheckInterpreter;
+        pytestCheckHookResources = ./pytest-check-hook-resources;
       };
       passthru = {
         tests =
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook-resources/expand-glob.py b/pkgs/development/interpreters/python/hooks/pytest-check-hook-resources/expand-glob.py
new file mode 100644
index 000000000000..6f091ca410af
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook-resources/expand-glob.py
@@ -0,0 +1,19 @@
+#!/usr/bin/env python3
+
+import glob
+import sys
+path_glob = sys.argv[1]
+do_print = sys.argv[2].strip() != ""
+attribute_description = sys.argv[2] if len(sys.argv) > 2 else "Glob"
+if not len(path_glob):
+    sys.exit('Got an empty {}. Aborting'.format(attribute_description.lower()))
+if do_print:
+    path_expanded = glob.glob(path_glob)
+    is_empty = not len(path_expanded)
+else:
+    is_empty = next(glob.iglob(path_glob), None) is None
+if is_empty:
+    sys.exit('{} "{}" does not match any paths. Aborting'.format(attribute_description, path_glob))
+if do_print:
+    for path in path_expanded:
+        print(path)
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index f116798506ba..68effd8ea9f0 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -39,19 +39,7 @@ function pytestCheckPhase() {
             # The `|| kill "$$"` trick propagates the errors from the process substitutiton subshell,
             # which is suggested by a StackOverflow answer: https://unix.stackexchange.com/a/217643
             readarray -t -O"${#flagsArray[@]}" flagsArray < <(
-                @pythonCheckInterpreter@ - "$path" <<EOF || kill "$$"
-import glob
-import sys
-path_glob=sys.argv[1]
-if not len(path_glob):
-    sys.exit('Got an empty enabled tests path glob. Aborting')
-path_expanded = glob.glob(path_glob)
-if not len(path_expanded):
-    sys.exit('Enabled tests path glob "{}" does not match any paths. Aborting'.format(path_glob))
-for path in path_expanded:
-    print(path)
-EOF
-            )
+                @pythonCheckInterpreter@ @pytestCheckHookResources@/expand-glob.py "$path" "1" "Enabled test path glob" || kill "$$")
         fi
     done
 
@@ -62,15 +50,7 @@ EOF
             flagsArray+=("--deselect=$path")
         else
             # Check if every path glob matches at least one path
-            @pythonCheckInterpreter@ - "$path" <<EOF
-import glob
-import sys
-path_glob=sys.argv[1]
-if not len(path_glob):
-    sys.exit('Got an empty disabled tests path glob. Aborting')
-if next(glob.iglob(path_glob), None) is None:
-    sys.exit('Disabled tests path glob "{}" does not match any paths. Aborting'.format(path_glob))
-EOF
+            @pythonCheckInterpreter@ @pytestCheckHookResources@/expand-glob.py "$path" "" "Disabled test path glob"
             flagsArray+=("--ignore-glob=$path")
         fi
     done
