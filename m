From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.{cov-core,nose-cov,dyn,pylti}: drop
Date: Mon, 20 May 2024 17:00:58 +0000
Message-ID: <313182.patch.a944737adfa6@nixpkgs.nixlore.dev>
In-Reply-To: <313182@nixpkgs.nixlore.dev>
References: <313182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313182/commits/a944737adfa6f1b21d2d1a9a780f74d6ea6c48b3
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cov-core/default.nix       | 18 -------
 .../python-modules/dyn/default.nix            | 33 ------------
 .../python-modules/nose-cov/default.nix       | 21 --------
 .../python-modules/pylti/default.nix          | 53 -------------------
 pkgs/top-level/python-aliases.nix             |  6 ++-
 pkgs/top-level/python-packages.nix            |  8 ---
 6 files changed, 5 insertions(+), 134 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cov-core/default.nix
 delete mode 100644 pkgs/development/python-modules/dyn/default.nix
 delete mode 100644 pkgs/development/python-modules/nose-cov/default.nix
 delete mode 100644 pkgs/development/python-modules/pylti/default.nix

diff --git a/pkgs/development/python-modules/cov-core/default.nix b/pkgs/development/python-modules/cov-core/default.nix
deleted file mode 100644
index 6a4610fc447c..000000000000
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
-    description = "Plugin core for use by pytest-cov, nose-cov and nose2-cov";
-  };
-}
diff --git a/pkgs/development/python-modules/dyn/default.nix b/pkgs/development/python-modules/dyn/default.nix
deleted file mode 100644
index c391250d9517..000000000000
--- a/pkgs/development/python-modules/dyn/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, pytest, pytest-cov, mock
-, pytest-xdist, cov-core, glibcLocales }:
-
-buildPythonPackage rec {
-  pname = "dyn";
-  version = "1.8.6";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-933etYrKRgSqJfOMIuIDL4Uv4/RdSEFMNWFtW5qiPpA=";
-  };
-
-  buildInputs = [ glibcLocales ];
-
-  nativeCheckInputs = [
-    pytest
-    pytest-cov
-    mock
-    pytest-xdist
-    cov-core
-  ];
-  # Disable checks because they are not stateless and require internet access.
-  doCheck = false;
-
-  LC_ALL="en_US.UTF-8";
-
-  meta = with lib; {
-    description = "Dynect dns lib";
-    homepage = "https://dyn.readthedocs.org/en/latest/intro.html";
-    license = licenses.bsd3;
-  };
-}
diff --git a/pkgs/development/python-modules/nose-cov/default.nix b/pkgs/development/python-modules/nose-cov/default.nix
deleted file mode 100644
index 8bb314f116f0..000000000000
--- a/pkgs/development/python-modules/nose-cov/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ buildPythonPackage, fetchPypi, lib, nose, cov-core }:
-
-buildPythonPackage rec {
-  pname = "nose-cov";
-  version = "1.6";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "04j4fw01bv648gimqqj4z88606lcczbm1k326agcc74gb4sh7v4b";
-  };
-
-  propagatedBuildInputs = [ nose cov-core ];
-
-  meta = with lib; {
-    homepage = "https://pypi.org/project/nose-cov/";
-    license = licenses.mit;
-    description = "This plugin produces coverage reports. It also supports coverage of subprocesses.";
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/pylti/default.nix b/pkgs/development/python-modules/pylti/default.nix
deleted file mode 100644
index a4f4abcb7304..000000000000
--- a/pkgs/development/python-modules/pylti/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, httplib2
-, oauth
-, oauth2
-, semantic-version
-, flask
-, httpretty
-, oauthlib
-, pyflakes
-, pytest
-, pytestcache
-, pytest-cov
-, cov-core
-, pytest-flakes
-, sphinx
-, mock
-, chalice
-, isPy27
-}:
-
-buildPythonPackage rec {
-  pname = "pylti";
-  version = "0.7.0";
-  format = "setuptools";
-
-  disabled = !isPy27;
-
-  # There is no need to fix mock. https://github.com/mitodl/pylti/pull/48
-  postPatch = ''
-    substituteInPlace setup.py --replace "mock==1.0.1" "mock"
-  '';
-
-  propagatedBuildInputs = [ httplib2 oauth oauth2 semantic-version ];
-  nativeCheckInputs = [
-    flask httpretty oauthlib pyflakes pytest pytestcache pytest-cov cov-core
-    pytest-flakes sphinx mock chalice
-  ];
-
-  src = fetchPypi {
-    pname = "PyLTI";
-    inherit version;
-    sha256 = "80938a235b1ab390f6889a95237d087ea7adde5cc50fcae9c80c49898e8ee78e";
-  };
-
-  meta = {
-    description = "Implementation of IMS LTI interface that works with edX";
-    homepage = "https://github.com/mitodl/pylti";
-    license = lib.licenses.bsdOriginal;
-    maintainers = with lib.maintainers; [ layus ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 58c93ec20cfe..755f10d25533 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -93,7 +93,8 @@ mapAliases ({
   CommonMark = commonmark; # added 2023-02-1
   ConfigArgParse = configargparse; # added 2021-03-18
   coronavirus = throw "coronavirus was removed, because the source is not providing the data anymore."; # added 2023-05-04
-  covCore = cov-core; # added 2024-01-03
+  covCore = throw "covCore was renamed to cov-core and subsequently removed since it has ben unmaintained since 2014"; # added 2024-05-20
+  cov-core = throw "cov-core has been removed, it was archived and unmaintained since 2014"; # added 2024-05-20
   cozy = throw "cozy was removed because it was not actually https://pypi.org/project/Cozy/."; # added 2022-01-14
   cryptacular = throw "cryptacular was removed, because it was disabled on all python version since 3.6 and last updated in 2021"; # Added 2024-05-13
   cryptography_vectors = "cryptography_vectors is no longer exposed in python*Packages because it is used for testing cryptography only."; # Added 2022-03-23
@@ -142,6 +143,7 @@ mapAliases ({
   doctest-ignore-unicode = throw "doctest-ignore-unicode has been removed since it has been unmaintained for 11 years"; # added 2024-05-20
   dogpile_cache = dogpile-cache; # added 2021-10-28
   dogpile-core = throw "dogpile-core is no longer maintained, use dogpile-cache instead"; # added 2021-11-20
+  dyn = throw "dyn has been removed because it is no longer maintained"; # added 2024-05-20
   eebrightbox = throw "eebrightbox is unmaintained upstream and has therefore been removed"; # added 2022-02-03
   EasyProcess = easyprocess; # added 2023-02-19
   email_validator = email-validator; # added 2022-06-22
@@ -302,6 +304,7 @@ mapAliases ({
   net2grid = gridnet; # add 2022-04-22
   nghttp2 = throw "in 1.52.0 removed deprecated python bindings."; # added 2023-06-08
   ninja-python = ninja; # add 2022-08-03
+  nose-cov = throw "nose-cov has been removed, it was archived and unmaintained since 2012"; # added 2024-05-20
   nosejs = throw "nosejs has been removed since it has not been maintained for 15 years and there are no dependent packages"; # added 2024-05-21
   nose-cover3 = throw "nose-cover3 has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-02-16
   nose-cprof = throw "nose-cprof has been removed since it has not been maintained for 7 years and there are no dependent packages"; # added 2024-05-21
@@ -361,6 +364,7 @@ mapAliases ({
   PyICU = pyicu; # Added 2022-12-22
   pyhs100 = throw "pyhs100 has been removed in favor of python-kasa."; # added 2024-01-05
   pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
+  pylti = throw "pylti has been removed becase it is unmaintained"; # added 2024-05-20
   PyLD = pyld; # added 2022-06-22
   pymaging = throw "pymaging has been removed because it has not been maintained for 10 years and has been archived."; # added 2023-11-04
   pymaging_png = throw "pymaging_png has been removed because it has not been maintained for 10 years and has been archived."; # added 2023-11-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c2774130f2d..687a5802278b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2494,8 +2494,6 @@ self: super: with self; {
 
   courlan = callPackage ../development/python-modules/courlan { };
 
-  cov-core = callPackage ../development/python-modules/cov-core { };
-
   coverage = callPackage ../development/python-modules/coverage { };
 
   coveralls = callPackage ../development/python-modules/coveralls { };
@@ -3658,8 +3656,6 @@ self: super: with self; {
 
   dwdwfsapi = callPackage ../development/python-modules/dwdwfsapi { };
 
-  dyn = callPackage ../development/python-modules/dyn { };
-
   dynalite-devices = callPackage ../development/python-modules/dynalite-devices { };
 
   dynalite-panel = callPackage ../development/python-modules/dynalite-panel { };
@@ -8861,8 +8857,6 @@ self: super: with self; {
 
   nose3 = callPackage ../development/python-modules/nose3 { };
 
-  nose-cov = callPackage ../development/python-modules/nose-cov { };
-
   nose-exclude = callPackage ../development/python-modules/nose-exclude { };
 
   nose-timer = callPackage ../development/python-modules/nose-timer { };
@@ -11293,8 +11287,6 @@ self: super: with self; {
 
   pylpsd = callPackage ../development/python-modules/pylpsd { };
 
-  pylti = callPackage ../development/python-modules/pylti { };
-
   pylutron = callPackage ../development/python-modules/pylutron { };
 
   pylutron-caseta = callPackage ../development/python-modules/pylutron-caseta { };
