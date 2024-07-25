From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sampledata: drop
Date: Thu, 25 Jul 2024 22:38:28 +0000
Message-ID: <330029.patch.435507519c28@nixpkgs.nixlore.dev>
In-Reply-To: <330029@nixpkgs.nixlore.dev>
References: <330029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330029/commits/435507519c28210d39891b8d091e41ef1a2fad77
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python312Package.sampledata: drop
---
 .../python-modules/sampledata/default.nix     | 43 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sampledata/default.nix

diff --git a/pkgs/development/python-modules/sampledata/default.nix b/pkgs/development/python-modules/sampledata/default.nix
deleted file mode 100644
index 4583375eea00..000000000000
--- a/pkgs/development/python-modules/sampledata/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  nose,
-  pytz,
-  six,
-  versiontools,
-}:
-
-buildPythonPackage rec {
-  pname = "sampledata";
-  version = "0.3.7";
-  format = "setuptools";
-
-  meta = {
-    description = "Sample Data generator for Python";
-    homepage = "https://github.com/jespino/sampledata";
-    license = lib.licenses.bsd3;
-  };
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1kx2j49lag30d32zhzsr50gl5b949wa4lcdap2filg0d07picsdh";
-  };
-
-  buildInputs = [
-    nose
-    versiontools
-  ];
-  propagatedBuildInputs = [
-    pytz
-    six
-  ];
-
-  # ERROR: test_image_path_from_directory (tests.tests.TestImageHelpers)
-  # ERROR: test_image_stream (tests.tests.TestImageHelpers)
-  doCheck = false;
-
-  checkPhase = ''
-    nosetests -e "TestImageHelpers"
-  '';
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1798f32356a7..181401067e81 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -517,6 +517,7 @@ mapAliases ({
   ruamel_yaml_clib = ruamel-yaml-clib; # added 2021-11-01
   inherit (super.pkgs) ruff-lsp; # added 2023-06-23
   runway-python = throw "SDK has been deprecated and was archived by upstream"; # added 2023-05-03
+  sampledata = throw "sampledata has been removed, it was unmaintained since 2017"; # added 2024-07-27
   sapi-python-client = kbcstorage; # added 2022-04-20
   scikitimage = scikit-image; # added 2023-05-14
   scikitlearn = scikit-learn; # added 2021-07-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9759073c4e6e..b4d443550155 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13880,8 +13880,6 @@ self: super: with self; {
 
   samarium = callPackage ../development/python-modules/samarium { };
 
-  sampledata = callPackage ../development/python-modules/sampledata { };
-
   samplerate = callPackage ../development/python-modules/samplerate {
     inherit (pkgs) libsamplerate;
   };
