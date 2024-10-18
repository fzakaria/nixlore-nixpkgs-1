From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.enum34: remove
Date: Fri, 18 Oct 2024 19:22:26 +0000
Message-ID: <349611.patch.05d18ca882a5@nixpkgs.nixlore.dev>
In-Reply-To: <349611@nixpkgs.nixlore.dev>
References: <349611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349611/commits/05d18ca882a596000a1ce2d2203185d684a94ee8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enum34 is no longer needed for recent Python releases
---
 .../python-modules/enum34/default.nix         | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/enum34/default.nix

diff --git a/pkgs/development/python-modules/enum34/default.nix b/pkgs/development/python-modules/enum34/default.nix
deleted file mode 100644
index 940fe7af28d3..000000000000
--- a/pkgs/development/python-modules/enum34/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pythonAtLeast,
-  unittestCheckHook,
-}:
-
-if pythonAtLeast "3.4" then
-  null
-else
-  buildPythonPackage rec {
-    pname = "enum34";
-    version = "1.1.10";
-
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "cce6a7477ed816bd2542d03d53db9f0db935dd013b70f336a95c73979289f248";
-    };
-
-    nativeCheckInputs = [ unittestCheckHook ];
-
-    meta = with lib; {
-      homepage = "https://pypi.python.org/pypi/enum34";
-      description = "Python 3.4 Enum backported to 3.3, 3.2, 3.1, 2.7, 2.6, 2.5, and 2.4";
-      license = licenses.bsd0;
-    };
-  }
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 322711518c5b..766c51aa0fb1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -178,6 +178,7 @@ mapAliases ({
   EasyProcess = easyprocess; # added 2023-02-19
   email_validator = email-validator; # added 2022-06-22
   enhancements = throw "enhancements is unmaintained upstream and has therefore been removed"; # added 2023-10-27
+  enum34 = throw "enum34 is no longer needed for recent Python releases"; # added 2024-10-17
   et_xmlfile = et-xmlfile; # added 2023-10-16
   etebase-server = throw "pkgs.python3.etebase-server has been removed, use pkgs.etebase-server"; # added 2024-07-16
   ev3dev2 = python-ev3dev2; # added 2023-06-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1df20a0804e3..922e50bec907 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4033,8 +4033,6 @@ self: super: with self; {
 
   enturclient = callPackage ../development/python-modules/enturclient { };
 
-  enum34 = callPackage ../development/python-modules/enum34 { };
-
   enum-compat = callPackage ../development/python-modules/enum-compat { };
 
   env-canada = callPackage ../development/python-modules/env-canada { };
