From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py3to2: remove
Date: Wed, 23 Oct 2024 07:53:58 +0000
Message-ID: <350661.patch.3ead276824c1@nixpkgs.nixlore.dev>
In-Reply-To: <350661@nixpkgs.nixlore.dev>
References: <350661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350661/commits/3ead276824c117da2df4abcd4445868fd9133cd2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

py3to2 is unmaintained and source is no longer available
Also, Python 2 is Eol for a while now.
---
 .../python-modules/3to2/default.nix           | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/3to2/default.nix

diff --git a/pkgs/development/python-modules/3to2/default.nix b/pkgs/development/python-modules/3to2/default.nix
deleted file mode 100644
index 7832a765a05f..000000000000
--- a/pkgs/development/python-modules/3to2/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pytest,
-}:
-
-buildPythonPackage rec {
-  pname = "py3to2";
-  version = "1.1.1";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "3to2";
-    extension = "zip";
-    sha256 = "fef50b2b881ef743f269946e1090b77567b71bb9a9ce64b7f8e699b562ff685c";
-  };
-
-  nativeCheckInputs = [ pytest ];
-
-  checkPhase = ''
-    py.test lib3to2/tests
-  '';
-
-  # Test failing due to upstream issue (https://bitbucket.org/amentajo/lib3to2/issues/50/testsuite-fails-with-new-python-35)
-  doCheck = false;
-
-  meta = {
-    homepage = "https://bitbucket.org/amentajo/lib3to2";
-    description = "Refactors valid 3.x syntax into valid 2.x syntax, if a syntactical conversion is possible";
-    mainProgram = "3to2";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mt-caret ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 20c66d01c0bb..3e32d5aea390 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -452,6 +452,7 @@ mapAliases ({
   pushbullet = pushbullet-py;  # Added 2022-10-15
   Pweave = pweave; # added 2023-02-19
   pxml = throw "pxml was removed, because it was disabled on all python version since 3.8 and last updated in 2020."; # added 2024-05-13
+  py3to2 = throw "py3to2 is unmaintained and source is no longer available"; # added 2024-10-23
   py-radix = throw "py-radix has been removed, since it abandoned"; # added 2023-07-07
   py_stringmatching = py-stringmatching; # added 2023-11-12
   py17track = throw "py17track was removed because Home Assistant switched to pyseventeentrack"; # added 2024-08-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c73c7c7651c6..0188a50e36a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11275,8 +11275,6 @@ self: super: with self; {
 
   py3status = callPackage ../development/python-modules/py3status { };
 
-  py3to2 = callPackage ../development/python-modules/3to2 { };
-
   py4j = callPackage ../development/python-modules/py4j { };
 
   pyacaia-async = callPackage ../development/python-modules/pyacaia-async { };
