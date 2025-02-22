From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mypy: refactor
Date: Sat, 22 Feb 2025 13:59:55 +0000
Message-ID: <384252.patch.f5dbdc9a4e67@nixpkgs.nixlore.dev>
In-Reply-To: <384252@nixpkgs.nixlore.dev>
References: <384252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384252/commits/f5dbdc9a4e6771211764c11496ae439e073f4d59
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mypy/default.nix           | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index 780a3ce968dd..1cf9a2a237e7 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -44,10 +44,6 @@ buildPythonPackage rec {
     hash = "sha256-Ha7icLFc4BL7a3NECcwX4dtWmkXctANCqu/IbrEnmjw=";
   };
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
   build-system = [
     mypy-extensions
     setuptools
@@ -67,13 +63,14 @@ buildPythonPackage rec {
     reports = [ lxml ];
   };
 
-  # Compile mypy with mypyc, which makes mypy about 4 times faster. The compiled
-  # version is also the default in the wheels on Pypi that include binaries.
-  # is64bit: unfortunately the build would exhaust all possible memory on i686-linux.
-  env.MYPY_USE_MYPYC = stdenv.buildPlatform.is64bit;
-
-  # when testing reduce optimisation level to reduce build time by 20%
-  env.MYPYC_OPT_LEVEL = 1;
+  env = {
+    # Compile mypy with mypyc, which makes mypy about 4 times faster. The compiled
+    # version is also the default in the wheels on Pypi that include binaries.
+    # is64bit: unfortunately the build would exhaust all possible memory on i686-linux.
+    MYPY_USE_MYPYC = stdenv.buildPlatform.is64bit;
+    # when testing reduce optimisation level to reduce build time by 20%
+    MYPYC_OPT_LEVEL = 1;
+  };
 
   pythonImportsCheck =
     [
@@ -124,9 +121,12 @@ buildPythonPackage rec {
       "mypyc/test/test_run.py"
     ];
 
-  passthru.tests = {
-    # Failing typing checks on the test-driver result in channel blockers.
-    inherit (nixosTests) nixos-test-driver;
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      # Failing typing checks on the test-driver result in channel blockers.
+      inherit (nixosTests) nixos-test-driver;
+    };
   };
 
   meta = {
