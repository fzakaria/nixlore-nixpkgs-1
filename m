From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-raisesregexp: drop
Date: Wed, 14 Aug 2024 04:13:10 +0000
Message-ID: <334533.patch.ec507024a55c@nixpkgs.nixlore.dev>
In-Reply-To: <334533@nixpkgs.nixlore.dev>
References: <334533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334533/commits/ec507024a55c22e5c782d738d5b51e5ea6ace7d2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-raisesregexp/default.nix           | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pytest-raisesregexp/default.nix

diff --git a/pkgs/development/python-modules/pytest-raisesregexp/default.nix b/pkgs/development/python-modules/pytest-raisesregexp/default.nix
deleted file mode 100644
index d9f2a8f4c07e..000000000000
--- a/pkgs/development/python-modules/pytest-raisesregexp/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  py,
-  pytest,
-}:
-
-buildPythonPackage rec {
-  pname = "pytest-raisesregexp";
-  version = "2.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "b54372494fc1f11388b1b9348aeb36b69609699eb8f46e0e010afc733d78236a";
-  };
-
-  buildInputs = [
-    py
-    pytest
-  ];
-
-  # https://github.com/kissgyorgy/pytest-raisesregexp/pull/3
-  prePatch = ''
-    sed -i '3i\import io' setup.py
-    substituteInPlace setup.py --replace "long_description=open('README.rst').read()," "long_description=io.open('README.rst', encoding='utf-8').read(),"
-  '';
-
-  meta = with lib; {
-    description = "Simple pytest plugin to look for regex in Exceptions";
-    homepage = "https://github.com/Walkman/pytest_raisesregexp";
-    license = with licenses; [ mit ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0158a964ae2a..8ce8398b92d4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -460,6 +460,7 @@ mapAliases ({
   pytest-pep8 = pytestpep8; # added 2021-01-04
   pytest-pep257 = throw "pytest-pep257 was removed, as the pep257 package was migrated into pycodestyle"; # added 2022-04-12
   pytest-pythonpath = throw "pytest-pythonpath is obsolete as of pytest 7.0.0 and has been removed"; # added 2022-03-09
+  pytest-raisesregexp = throw "pytest-raisesregexp was removed because it is archived since November 2017"; # added 2024-08-14
   pytest-sanic = throw "pytest-sanic has been removed because it is unmaintained and broken"; # added 2023-06-22
   pytestpep8 = throw "pytestpep8 was removed because it is abandoned and no longer compatible with pytest v6.0"; # added 2020-12-10
   pytestquickcheck = pytest-quickcheck; # added 2021-07-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac6b04ff3897..0efd25e217b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12611,8 +12611,6 @@ self: super: with self; {
 
   pytest-raises = callPackage ../development/python-modules/pytest-raises { };
 
-  pytest-raisesregexp = callPackage ../development/python-modules/pytest-raisesregexp { };
-
   pytest-raisin = callPackage ../development/python-modules/pytest-raisin { };
 
   pytest-randomly = callPackage ../development/python-modules/pytest-randomly { };
