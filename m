From: "Yoann Beaugnon" <yoann@beaugnon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stestrCheckHook: Add a hook to run stestr tests
Date: Fri, 26 Jan 2024 21:47:46 +0000
Message-ID: <284113.patch.556ed326f5e1@nixpkgs.nixlore.dev>
In-Reply-To: <284113@nixpkgs.nixlore.dev>
References: <284113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284113/commits/556ed326f5e1276131e66be3532c5087446c8e29
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     |  9 ++++
 .../python/hooks/stestr-check-hook.sh         | 48 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/stestr-check-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 0557c62eeff4..e51981e52bfa 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -213,6 +213,15 @@ in {
         };
       } ./setuptools-rust-hook.sh) {};
 
+  stestrCheckHook = callPackage ({ makePythonHook, stestr }:
+    makePythonHook {
+      name = "unittest-check-hook";
+      propagatedBuildInputs = [ stestr ];
+      substitutions = {
+        inherit pythonCheckInterpreter;
+      };
+    } ./stestr-check-hook.sh) {};
+
   unittestCheckHook = callPackage ({ makePythonHook }:
     makePythonHook {
       name = "unittest-check-hook";
diff --git a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
new file mode 100644
index 000000000000..206992354d82
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
@@ -0,0 +1,48 @@
+# Setup hook for stestr.
+echo "Sourcing stestr-check-hook"
+
+declare -ar disabledTests
+
+function _stestrComputeDisabledTestsString() {
+    regex=""
+    for test in "$@"; do
+        if [ -n "$regex" ]; then
+            regex+="|"
+        fi
+        regex+="^($( echo "$test" | sed -s 's/\./\\\./'))"
+    done
+    echo "$regex"
+}
+
+
+function stestrCheckPhase() {
+    echo "Executing stestrCheckPhase"
+    runHook preCheck
+
+    args=" -m stestr run"
+    if [ -n "$disabledTests" ]; then
+        args+=" -E '$(_stestrComputeDisabledTestsString $disabledTests)'"
+     fi
+
+    eval "@pythonCheckInterpreter@ $args"
+
+    runHook postCheck
+    echo "Finished executing stestrCheckPhase"
+}
+
+if [ -z "${dontUseStestrCheck-}" ] && [ -z "${installCheckPhase-}" ]; then
+    echo "Using stestrCheckPhase"
+    preDistPhases+=" stestrCheckPhase"
+
+    # It's almost always the case that setuptoolsCheckPhase should not be ran
+    # when the stestrCheckHook is being ran
+    if [ -z "${useSetuptoolsCheck-}" ]; then
+        dontUseSetuptoolsCheck=1
+
+        # Remove command if already injected into preDistPhases
+        if [[ "$preDistPhases" =~ "setuptoolsCheckPhase" ]]; then
+            echo "Removing setuptoolsCheckPhase"
+            preDistPhases=${preDistPhases/setuptoolsCheckPhase/}
+        fi
+    fi
+fi
