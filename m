From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.pytest-cram: remove
Date: Thu, 21 Mar 2024 17:18:15 +0000
Message-ID: <297772.patch.2af447b44d12@nixpkgs.nixlore.dev>
In-Reply-To: <297772@nixpkgs.nixlore.dev>
References: <297772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297772/commits/2af447b44d12ebdd70b517a6051eed488a223ae9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-cram has been removed, as it is unmaintained and broken
---
 .../python-modules/pytest-cram/default.nix    | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pytest-cram/default.nix

diff --git a/pkgs/development/python-modules/pytest-cram/default.nix b/pkgs/development/python-modules/pytest-cram/default.nix
deleted file mode 100644
index 7aa58096f1bf..000000000000
--- a/pkgs/development/python-modules/pytest-cram/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, pytest, cram, bash }:
-
-buildPythonPackage rec {
-  version = "0.2.2";
-  format = "setuptools";
-  pname = "pytest-cram";
-
-  nativeCheckInputs = [ pytest ];
-  propagatedBuildInputs = [ cram ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0405ymmrsv6ii2qhq35nxfjkb402sdb6d13xnk53jql3ybgmiqq0";
-    extension = "tar.gz";
-  };
-
-  postPatch = ''
-    substituteInPlace pytest_cram/tests/test_options.py \
-      --replace "/bin/bash" "${bash}/bin/bash"
-  '';
-
-  # Remove __init__.py from tests folder, otherwise pytest raises an error that
-  # the imported and collected modules are different.
-  checkPhase = ''
-    rm pytest_cram/tests/__init__.py
-    pytest pytest_cram/ --ignore=pytest_cram/tests/test_examples.py
-  '';
-
-  meta = {
-    description = "Test command-line applications with pytest and cram";
-    homepage = "https://github.com/tbekolay/pytest-cram";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jluttine ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0b9c060892eb..648ff69b7192 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -387,6 +387,7 @@ mapAliases ({
   PyStemmer = pystemmer; # added 2023-02-19
   pytest_6 = pytest; # added 2022-02-10
   pytestcov = pytest-cov; # added 2021-01-04
+  pytest-cram = throw "pytest-cram has been removed, as it is unmaintained and broken"; # added 2024-03-22
   pytest-ordering = throw "pytest-ordering has been removed, since it is no longer maintained and broken"; # added 2023-06-22
   pytest-pep8 = pytestpep8; # added 2021-01-04
   pytest-pep257 = throw "pytest-pep257 was removed, as the pep257 package was migrated into pycodestyle"; # added 2022-04-12
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b4ca308eff24..163707dfcc48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11804,8 +11804,6 @@ self: super: with self; {
 
   pytest-cov = callPackage ../development/python-modules/pytest-cov { };
 
-  pytest-cram = callPackage ../development/python-modules/pytest-cram { };
-
   pytest-datadir = callPackage ../development/python-modules/pytest-datadir { };
 
   pytest-datafiles = callPackage ../development/python-modules/pytest-datafiles { };
