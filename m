From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/99] python313Packages.tsfresh: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:30 +0000
Message-ID: <413119.patch.c09e132050e4@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/c09e132050e4a76b56dc851707b6aabf8630db16
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tsfresh/default.nix            |  3 ++-
 .../tsfresh/remove-pytest-coverage-flags.patch    | 15 ---------------
 2 files changed, 2 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tsfresh/remove-pytest-coverage-flags.patch

diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
index 3b8b7d75c447..50d2d0d9a92c 100644
--- a/pkgs/development/python-modules/tsfresh/default.nix
+++ b/pkgs/development/python-modules/tsfresh/default.nix
@@ -17,6 +17,7 @@
   stumpy,
   cloudpickle,
   pytestCheckHook,
+  pytest-cov-stub,
   pytest-xdist,
   mock,
   matplotlib,
@@ -43,7 +44,6 @@ buildPythonPackage rec {
   patches = [
     # The pyscaffold is not a build dependency but just a python project bootstrapping tool, so we do not need it
     ./remove-pyscaffold.patch
-    ./remove-pytest-coverage-flags.patch
   ];
 
   dependencies = [
@@ -63,6 +63,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     pytest-xdist
     mock
     matplotlib
diff --git a/pkgs/development/python-modules/tsfresh/remove-pytest-coverage-flags.patch b/pkgs/development/python-modules/tsfresh/remove-pytest-coverage-flags.patch
deleted file mode 100644
index 86b29606a6e3..000000000000
--- a/pkgs/development/python-modules/tsfresh/remove-pytest-coverage-flags.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/setup.cfg b/setup.cfg
-index e29e54e..fe8892f 100644
---- a/setup.cfg
-+++ b/setup.cfg
-@@ -99,10 +99,6 @@ extras = True
- # e.g. --cov-report html (or xml) for html/xml output or --junitxml junit.xml
- # in order to write a coverage file that can be read by Jenkins.
- junit_family = xunit2
--addopts =
--    --cov tsfresh --cov-report term-missing
--    --verbose
--    #-n auto
- testpaths = tests
- filterwarnings =
- 
