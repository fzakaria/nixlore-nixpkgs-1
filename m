From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.testing-postgresql: remove
Date: Sun, 25 May 2025 21:45:12 +0000
Message-ID: <410930.patch.0736438ef86d@nixpkgs.nixlore.dev>
In-Reply-To: <410930@nixpkgs.nixlore.dev>
References: <410930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410930/commits/0736438ef86dff359a2ad51ba1090f99ea2f5b55
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not used by other packages and unmaintained since 2017.
---
 .../testing-postgresql/default.nix            | 71 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/development/python-modules/testing-postgresql/default.nix

diff --git a/pkgs/development/python-modules/testing-postgresql/default.nix b/pkgs/development/python-modules/testing-postgresql/default.nix
deleted file mode 100644
index 5a786a4b01d2..000000000000
--- a/pkgs/development/python-modules/testing-postgresql/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pg8000,
-  postgresql,
-  psycopg2,
-  pytestCheckHook,
-  pythonOlder,
-  sqlalchemy,
-  testing-common-database,
-}:
-
-buildPythonPackage {
-  pname = "testing-postgresql";
-  # Version 1.3.0 isn't working so let's use the latest commit from GitHub
-  version = "unstable-2017-10-31";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "tk0miya";
-    repo = "testing.postgresql";
-    rev = "c81ded434d00ec8424de0f9e1f4063c778c6aaa8";
-    hash = "sha256-A4tahAaa98X66ZYa3QxIQDZkwAwVB6ZDRObEhkbUWKs=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    testing-common-database
-    pg8000
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    psycopg2
-    sqlalchemy
-  ];
-
-  # Add PostgreSQL to search path
-  prePatch = ''
-    substituteInPlace src/testing/postgresql.py \
-      --replace-fail "/usr/local/pgsql" "${postgresql}"
-  '';
-
-  pythonRelaxDeps = [ "pg8000" ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "pg8000 >= 1.10" "pg8000"
-    substituteInPlace tests/test_postgresql.py \
-      --replace-fail "self.assertRegexpMatches" "self.assertRegex"
-  '';
-
-  pythonImportsCheck = [ "testing.postgresql" ];
-
-  # Fix tests for Darwin build. See:
-  # https://github.com/NixOS/nixpkgs/pull/74716#issuecomment-598546916
-  __darwinAllowLocalNetworking = true;
-
-  meta = with lib; {
-    description = "Use temporary postgresql instance in testing";
-    homepage = "https://github.com/tk0miya/testing.postgresql";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ jluttine ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b94e26f4121e..d26929abb41b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -751,6 +751,7 @@ mapAliases ({
   tensorflow-estimator_2 = tensorflow-estimator; # added 2021-11-25
   tensorflow-tensorboard = tensorboard; # added 2022-03-06
   tensorflow-tensorboard_2 = tensorflow-tensorboard; # added 2021-11-25
+  testing-postgresql = throw "testing-postgresql has been removed, since it is unmaintained since 2017"; # added 2025-05-25
   tilestache = throw "tilestache is unmaintained and Python3 compatibility is unknown"; # Added 2025-03-23
   Theano = theano; # added 2023-02-19
   TheanoWithCuda = theanoWithCuda; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7517bfd26122..2da8c8953ede 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17288,8 +17288,6 @@ self: super: with self; {
 
   testing-common-database = callPackage ../development/python-modules/testing-common-database { };
 
-  testing-postgresql = callPackage ../development/python-modules/testing-postgresql { };
-
   testpath = callPackage ../development/python-modules/testpath { };
 
   testrail-api = callPackage ../development/python-modules/testrail-api { };
