From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/modules: Add error context "loading imports of module"
Date: Sat, 04 Jan 2025 20:42:53 +0000
Message-ID: <370967.patch.39f747290c0d@nixpkgs.nixlore.dev>
In-Reply-To: <370967@nixpkgs.nixlore.dev>
References: <370967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370967/commits/39f747290c0dbc673149033f09e6394dc49f2c57
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will appear for errors during the loading and syntax checking of
modules, but not when it has started processing declarations.

It does not form long traces containing the whole chain of imports.
This is good, because only the tip tends to be relevant.
Note that the parent's filename is propagated into anonymous modules.
---
 lib/modules.nix                               |  5 ++-
 lib/tests/modules.sh                          | 34 +++++++++++++++++++
 .../error-context-imports-anonymous.nix       | 13 +++++++
 ...mports-fail-in-body-infinite-recursion.nix |  8 +++++
 ...context-imports-fail-in-body-structure.nix | 15 ++++++++
 .../error-context-imports-fail-in-body.nix    |  8 +++++
 lib/tests/modules/error-context-imports.nix   | 14 ++++++++
 7 files changed, 96 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/error-context-imports-anonymous.nix
 create mode 100644 lib/tests/modules/error-context-imports-fail-in-body-infinite-recursion.nix
 create mode 100644 lib/tests/modules/error-context-imports-fail-in-body-structure.nix
 create mode 100644 lib/tests/modules/error-context-imports-fail-in-body.nix
 create mode 100644 lib/tests/modules/error-context-imports.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index f5b8af0e9858..de3ea2c350cf 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -404,7 +404,10 @@ let
           };
         in parentFile: parentKey: initialModules: args: collectResults (imap1 (n: x:
           let
-            module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
+            module =
+              builtins.addErrorContext
+                "while loading imports of module `${parentFile}`"
+                (checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x));
             collectedImports = collectStructuredModules module._file module.key module.imports args;
           in {
             key = module.key;
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index beb191aed0c1..ffd9390fe32b 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -107,6 +107,31 @@ checkConfigError() {
     fi
 }
 
+checkConfigNotError() {
+    local errorContains=$1
+    local err=""
+    shift
+    if err="$(evalConfig "$@" 2>&1 >/dev/null)"; then
+        logStartFailure
+        echo "ACTUAL: exit code 0, output:"
+        reportFailure "$@"
+        echo "EXPECTED: non-zero exit code"
+        logFailure
+        logEndFailure
+    else
+        if echo "$err" | grep -zP --silent "$errorContains" ; then
+            logStartFailure
+            echo "ACTUAL:"
+            reportFailure "$@"
+            echo "EXPECTED: log does not contain '$errorContains'"
+            logFailure
+            logEndFailure
+        else
+            ((++pass))
+        fi
+    fi
+}
+
 # Shorthand meta attribute does not duplicate the config
 checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
@@ -535,6 +560,15 @@ checkConfigError 'Type foo defines both `functor.payload` and `functor.wrapped`
 # because of an `extendModules` bug, issue 168767.
 checkConfigOutput '^1$' config.sub.specialisation.value ./extendModules-168767-imports.nix
 
+# Imports error context
+checkConfigError 'while loading imports of module .a.' config.result ./error-context-imports.nix
+checkConfigError 'while loading imports of module .a-parent.' config.result ./error-context-imports-anonymous.nix
+# Full ancestry is generally not relevant, so we don't want to pollute the trace with it. Note that addErrorContext is printed regardless of --no-show-trace.
+checkConfigNotError 'while loading imports of module .not-this-file.' config.result ./error-context-imports.nix
+checkConfigError 'while loading imports of module .a.' config.result ./error-context-imports-fail-in-body.nix
+checkConfigError 'while loading imports of module .a.' config.result ./error-context-imports-fail-in-body-structure.nix
+checkConfigError 'while loading imports of module .a.' config.result ./error-context-imports-fail-in-body-infinite-recursion.nix
+
 # Class checks, evalModules
 checkConfigOutput '^{}$' config.ok.config ./class-check.nix
 checkConfigOutput '"nixos"' config.ok.class ./class-check.nix
diff --git a/lib/tests/modules/error-context-imports-anonymous.nix b/lib/tests/modules/error-context-imports-anonymous.nix
new file mode 100644
index 000000000000..db007d865d9a
--- /dev/null
+++ b/lib/tests/modules/error-context-imports-anonymous.nix
@@ -0,0 +1,13 @@
+let
+  b =
+    abort "bad file or whatever";
+  a =
+    {
+      # anonymous module
+      imports = [ b ];
+    };
+in
+{
+  _file = "a-parent";
+  imports = [ a ];
+}
diff --git a/lib/tests/modules/error-context-imports-fail-in-body-infinite-recursion.nix b/lib/tests/modules/error-context-imports-fail-in-body-infinite-recursion.nix
new file mode 100644
index 000000000000..fc713d891440
--- /dev/null
+++ b/lib/tests/modules/error-context-imports-fail-in-body-infinite-recursion.nix
@@ -0,0 +1,8 @@
+let
+  b =
+    { someUnknownArg, ... }: someUnknownArg;
+in
+{
+  _file = "a";
+  imports = [ b ];
+}
diff --git a/lib/tests/modules/error-context-imports-fail-in-body-structure.nix b/lib/tests/modules/error-context-imports-fail-in-body-structure.nix
new file mode 100644
index 000000000000..d98458513396
--- /dev/null
+++ b/lib/tests/modules/error-context-imports-fail-in-body-structure.nix
@@ -0,0 +1,15 @@
+let
+  b =
+    { ... }: {
+      _file = "b";
+      options = { };
+      config = { };
+
+      # This will be rejected, because this is not a shorthand module syntax.
+      dummyBadAttr = { };
+    };
+in
+{
+  _file = "a";
+  imports = [ b ];
+}
diff --git a/lib/tests/modules/error-context-imports-fail-in-body.nix b/lib/tests/modules/error-context-imports-fail-in-body.nix
new file mode 100644
index 000000000000..de8c488783d8
--- /dev/null
+++ b/lib/tests/modules/error-context-imports-fail-in-body.nix
@@ -0,0 +1,8 @@
+let
+  b =
+    { ... }: abort "bad module";
+in
+{
+  _file = "a";
+  imports = [ b ];
+}
diff --git a/lib/tests/modules/error-context-imports.nix b/lib/tests/modules/error-context-imports.nix
new file mode 100644
index 000000000000..de207406b9e2
--- /dev/null
+++ b/lib/tests/modules/error-context-imports.nix
@@ -0,0 +1,14 @@
+let
+  b =
+    abort "bad file or whatever";
+  a =
+    {
+      _file = "a";
+      imports = [ b ];
+    };
+in
+{
+  # This _file will not be reported.
+  _file = "not-this-file";
+  imports = [ a ];
+}
