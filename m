From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.pytestCheckHook: take pytestDefaultMode and default to "importlib"
Date: Wed, 18 Jun 2025 13:02:36 +0000
Message-ID: <417836.patch.f909a4733b40@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836/commits/f909a4733b40983004fb1c678645606b0af4c3d8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md    | 10 ++++
 .../test_pytest_get_value.py                  |  3 +
 .../python/hooks/pytest-check-hook.sh         | 60 +++++++++++++++++++
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/pytest-check-hook-resources/test_pytest_get_value.py

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 0a69d93bb745..63fd41aaabd6 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1321,6 +1321,16 @@ Adding `pytest` is not required, since it is included with `pytestCheckHook`.
 
 `pytestCheckHook` recognizes the following attributes:
 
+`pytestImportMode` (default to `"importlib"`)
+
+:   To specify how pytest imports test modules it discovers to `sys.path`.
+
+    Its value should be one of `"prepend"`, `"append"`, or `"importlib"`.
+
+    `pytestCheckHook` default to choose `"importlib"`, as it can import test modules without touching `sys.path`, making the test modules use the installed module instead of the unbuilt module in the build directory.
+
+    (For reference, pytest defaults to use the `"append"` behaviour.)
+
 `enabledTestPaths` and `disabledTestPaths`
 
 :   To specify path globs (files or directories) or test items.
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook-resources/test_pytest_get_value.py b/pkgs/development/interpreters/python/hooks/pytest-check-hook-resources/test_pytest_get_value.py
new file mode 100644
index 000000000000..ea6886a34235
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook-resources/test_pytest_get_value.py
@@ -0,0 +1,3 @@
+def test_pytestconfig_getoption_addopts(pytestconfig):
+    with open(3, "w") as output_file:
+        print(pytestconfig.getoption("addopts", ""), end="", file=output_file)
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 68effd8ea9f0..c84be5301c3f 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -27,6 +27,66 @@ function pytestCheckPhase() {
     # Compose arguments
     local -a flagsArray=()
 
+    local _pytestFlags_asArray=()
+    concatTo _pytestFlags_asArray pytestFlags
+
+    local -a overrideIniFlags=()
+    local _flag
+    for _flag in $_pytest_config_addopts; do
+        if [[ "$_flag" =~ ^(-o|--override-ini[=\ ])(.*)$ ]]; then
+            overrideIniFlags+=("$_flag")
+        fi
+    done
+
+    # For backward compatibility to existing `--import-mode` flag in `pytestFlags`
+    if [[ -z "${pytestImportMode-}" ]]; then
+        local _flag
+        for _flag in "${_pytestFlags_asArray[@]}"; do
+            if [[ "$_flag" =~ ^--import-mode[=\ ](.+)$ ]]; then
+                pytestImportMode="${BASH_REMATCH[1]}"
+            fi
+        done
+        if [[ -n "${pytestImportMode-}" ]]; then
+            echo "pytestCheckHook: --import-mode flag has been added with pytestFlags" >&2
+            dontAddPytestImportMode=1
+        fi
+    fi
+
+    # In case pytest configuration addopts set --import-mode, observe its value.
+    if [[ -z "${pytestImportMode-}" ]]; then
+        local _flag _pytest_config_addopts
+        _pytest_config_addopts="$(
+            echo "pytestCheckHook: getting pytestconfig.addopts value by running pytest" >&2
+            pytest \
+              -p no:cacheprovider "${overrideIniFlags[@]}" \
+              @pytestCheckHookResources@/test_pytest_get_value.py::test_pytestconfig_getoption_addopts \
+              3>&1 1>/dev/null
+            echo "pytestCheckHook: finished getting pytestconfig.addopts value by running pytest" >&2
+        )"
+        if [[ -n "$_pytest_config_addopts" ]]; then
+            for _flag in $_pytest_config_addopts; do
+                if [[ "$_flag" =~ ^--import-mode[=\ ](.*)$ ]]; then
+                    pytestImportMode="${BASH_REMATCH[1]}"
+                fi
+            done
+        fi
+        if [[ -n "${pytestImportMode-}" ]]; then
+            echo "--import-mode flag has been added with pytest configuration addopts" >&2
+            dontAddPytestImportMode=1
+        fi
+    fi
+
+    # Default pytestImportMode to "importlib", contrary to pytest's default behaviour "prepend".
+    # pytestImportMode = "importlib" makes pytest import the test modules without modifying `sys.path`,
+    # allowing installed modules (instead of the unbuilt modules in CWD) to be used by the test modules.
+    : "${pytestImportMode:=importlib}"
+
+    echo "pytestCheckHook: pytestImprotMode is $pytestImportMode" >&2
+
+    if [[ -z "${dontAddPytestImportMode-}" ]]; then
+        flagsArray+=(--import-mode="$pytestImportMode")
+    fi
+
     local -a _pathsArray
     local path
 
