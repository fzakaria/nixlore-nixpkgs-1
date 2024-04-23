From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.cbor: remove
Date: Tue, 23 Apr 2024 13:10:58 +0000
Message-ID: <306280.patch.e87283c9250d@nixpkgs.nixlore.dev>
In-Reply-To: <306280@nixpkgs.nixlore.dev>
References: <306280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306280/commits/e87283c9250dbfb72af894256e9b73b90f1a12dd
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* no upstream repository
* inactive since 2016
---
 .../python-modules/cbor/default.nix           | 23 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cbor/default.nix

diff --git a/pkgs/development/python-modules/cbor/default.nix b/pkgs/development/python-modules/cbor/default.nix
deleted file mode 100644
index 3d33c3ce24f7..000000000000
--- a/pkgs/development/python-modules/cbor/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "cbor";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1dmv163cnslyqccrybkxn0c9s1jk1mmafmgxv75iamnz5lk5l8hk";
-  };
-
-  # Tests are excluded from PyPI and four unit tests are also broken:
-  # https://github.com/brianolson/cbor_py/issues/6
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://bitbucket.org/bodhisnarkva/cbor";
-    description = "Concise Binary Object Representation (CBOR) library";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ oxzi ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b4753e4d185..3fd8ced3cc26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1946,8 +1946,6 @@ self: super: with self; {
 
   cbor2 = callPackage ../development/python-modules/cbor2 { };
 
-  cbor = callPackage ../development/python-modules/cbor { };
-
   cccolutils = callPackage ../development/python-modules/cccolutils { };
 
   cdcs = callPackage ../development/python-modules/cdcs { };
