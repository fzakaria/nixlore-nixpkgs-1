From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-package: init at 0.17.2
Date: Wed, 23 Apr 2025 11:43:03 +0000
Message-ID: <399311.r2786996500@nixpkgs.nixlore.dev>
In-Reply-To: <399311@nixpkgs.nixlore.dev>
References: <399311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399311#pullrequestreview-2786996500
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the path to the package should be `pkgs/development/python-modules/ament-package/default.nix` (hence `_` to `-`).

Here's the patch fixing this and a couple of other things.

```diff
diff --git a/pkgs/development/python-modules/ament_package/default.nix b/pkgs/development/python-modules/ament-package/default.nix
rename from pkgs/development/python-modules/ament_package/default.nix
rename to pkgs/development/python-modules/ament-package/default.nix
index f4c40d8284..b01c53080a 100644
--- a/pkgs/development/python-modules/ament_package/default.nix
+++ b/pkgs/development/python-modules/ament-package/default.nix
@@ -2,10 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flake8,
+  setuptools,
   importlib-metadata,
   importlib-resources,
-  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -16,7 +15,7 @@
   src = fetchFromGitHub {
     owner = "ament";
     repo = "ament_package";
-    rev = "${version}";
+    tag = "${version}";
     hash = "sha256-+Jfj8mkvrpJnd3oPhOo2E5cvVO9ujez0mrpsj2taOOU=";
   };
 
@@ -31,18 +30,8 @@
 
   pythonImportsCheck = [ "ament_package" ];
 
-  nativeCheckInputs = [
-    #Please do not suggest a `pytestCheckHook`! Currently all built-in tests of the corresponding source code are broken and pytest also breaks if you try to trigger the tests of the repository. Importing works. Nothing more right now.
-    flake8
-  ];
-
-  disabledTests = [
-    # Fix the test flags
-    "test_flake8"
-  ];
-
-  # Tests doesn't work
-  doCheck = true;
+  # Tests are currently broken
+  doCheck = false;
 
   meta = {
     description = "The parser for the manifest files in the ament buildsystem";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2ece9f86c..2e6f4652e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -632,7 +632,7 @@
 
   amcrest = callPackage ../development/python-modules/amcrest { };
 
-  ament_package = callPackage ../development/python-modules/ament_package { };
+  ament-package = callPackage ../development/python-modules/ament-package { };
 
   amply = callPackage ../development/python-modules/amply { };
```
