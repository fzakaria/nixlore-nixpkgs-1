From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytestCheckHook: reference to installed site packgaes by default
Date: Sun, 15 Jun 2025 22:45:33 +0000
Message-ID: <417079.patch.052b0c4f2792@nixpkgs.nixlore.dev>
In-Reply-To: <417079@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079/commits/052b0c4f27926e45fa1e5435725a26cd31566c2b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference to the installed site packages by default when running pytest
instead of referencing the packages in the source.

Recognize the argument `dontCheckWithSitePackages` to opt out.
---
 doc/languages-frameworks/python.section.md             |  4 ++++
 doc/release-notes/rl-2511.section.md                   |  3 ++-
 pkgs/development/interpreters/python/hooks/default.nix |  2 +-
 .../interpreters/python/hooks/pytest-check-hook.sh     | 10 ++++++++++
 4 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index c77be7a87002..1ede6f582dd5 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1332,6 +1332,10 @@ Adding `pytest` is not required, since it is included with `pytestCheckHook`.
 
 :   To append additional command-line arguments to `pytest`.
 
+`dontCheckWithSitePackages`
+
+:   Not to append the installed site packages to `PYTHONPATH` when running `pytest`.
+
 By default, `pytest` automatically discovers which tests to run.
 If tests are explicitly enabled, only those tests will run.
 A test, that is both enabled and disabled, will not run.
diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index ba758d5b3915..dc009612c44b 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -34,8 +34,9 @@
 
 - `meta.mainProgram`: Changing this `meta` entry can lead to a package rebuild due to being used to determine the `NIX_MAIN_PROGRAM` environment variable.
 
-- `versionCheckHook`: Packages that previously relied solely on `pname` to locate the program used to version check, but have a differing `meta.mainProgram` entry, might now fail.
+- `pytestCheckHook` now default to reference installed Python site packages inside `$out` rather than the same packages in the source directory. To opt out this behaviour, set `dontCheckWithSitePackages = true`.
 
+- `versionCheckHook`: Packages that previously relied solely on `pname` to locate the program used to version check, but have a differing `meta.mainProgram` entry, might now fail.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index d80013fa212d..f76c8d16a39e 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -157,7 +157,7 @@ in
       name = "pytest-check-hook";
       propagatedBuildInputs = [ pytest ];
       substitutions = {
-        inherit pythonCheckInterpreter;
+        inherit pythonCheckInterpreter pythonSitePackages;
       };
       passthru = {
         tests = {
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 75e4ae3ceebf..cd968f1f4f55 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -88,8 +88,18 @@ EOF
 
     concatTo flagsArray pytestFlags
     echoCmd 'pytest flags' "${flagsArray[@]}"
+
+    _pathonPathOld="$PYTHONPATH"
+    if [[ -z "${dontCheckWithSitePackages}" ]]; then
+        # Reference to the installed (built) site packages
+        # instead of those in the source.
+        addToSearchPath PYTHONPATH "$out"/@pythonSitePackages@
+    fi
+
     @pythonCheckInterpreter@ -m pytest "${flagsArray[@]}"
 
+    export PYTHONPATH=$_pathonPathOld
+
     runHook postCheck
     echo "Finished executing pytestCheckPhase"
 }
