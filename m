From: "Hariom Narang" <hariom.2711@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.covCore: remove because outdated
Date: Tue, 14 Nov 2023 17:50:11 +0000
Message-ID: <267495.patch.3b962763f499@nixpkgs.nixlore.dev>
In-Reply-To: <267495@nixpkgs.nixlore.dev>
References: <267495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267495/commits/3b962763f499d1a553d364e76742b0ce5603a509
X-GitHub-Login: narang99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cov-core/default.nix        | 18 ------------------
 .../python-modules/pylti/default.nix           |  2 +-
 pkgs/top-level/python-aliases.nix              |  2 ++
 pkgs/top-level/python-packages.nix             |  2 --
 4 files changed, 3 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cov-core/default.nix

diff --git a/pkgs/development/python-modules/cov-core/default.nix b/pkgs/development/python-modules/cov-core/default.nix
deleted file mode 100644
index 73a690410036..000000000000
--- a/pkgs/development/python-modules/cov-core/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, coverage }:
-
-buildPythonPackage rec {
-  pname = "cov-core";
-  version = "1.15.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0k3np9ymh06yv1ib96sb6wfsxjkqhmik8qfsn119vnhga9ywc52a";
-  };
-
-  propagatedBuildInputs = [ coverage ];
-
-  meta = with lib; {
-    description = "Plugin core for use by pytest-cov and nose2-cov";
-  };
-}
diff --git a/pkgs/development/python-modules/pylti/default.nix b/pkgs/development/python-modules/pylti/default.nix
index 023347c6ad7b..25a865030d41 100644
--- a/pkgs/development/python-modules/pylti/default.nix
+++ b/pkgs/development/python-modules/pylti/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ httplib2 oauth oauth2 semantic-version ];
   nativeCheckInputs = [
-    flask httpretty oauthlib pyflakes pytest pytestcache pytest-cov 
+    flask httpretty oauthlib pyflakes pytest pytestcache pytest-cov
     pytest-flakes sphinx mock chalice
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 04fa37576f30..675b3c65808f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -85,6 +85,8 @@ mapAliases ({
   CommonMark = commonmark; # added 2023-02-1
   ConfigArgParse = configargparse; # added 2021-03-18
   coronavirus = throw "coronavirus was removed, because the source is not providing the data anymore."; # added 2023-05-04
+  cov-core = throw "cov-core was removed because it is outdated";
+  covCore = throw "covCore was removed because it is outdated";
   cozy = throw "cozy was removed because it was not actually https://pypi.org/project/Cozy/."; # added 2022-01-14
   cryptography_vectors = "cryptography_vectors is no longer exposed in python*Packages because it is used for testing cryptography only."; # Added 2022-03-23
   cx_Freeze = cx-freeze; # added 2023-08-02
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6539b255c145..77b433d079cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2350,8 +2350,6 @@ self: super: with self; {
 
   cot = callPackage ../development/python-modules/cot { };
 
-  covCore = callPackage ../development/python-modules/cov-core { };
-
   coverage = callPackage ../development/python-modules/coverage { };
 
   coveralls = callPackage ../development/python-modules/coveralls { };
