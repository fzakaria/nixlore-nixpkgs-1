From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.inline-snapshot: 0.20.5 -> 0.21.3
Date: Wed, 02 Apr 2025 19:42:00 +0000
Message-ID: <395578.patch.a8dd816e19f6@nixpkgs.nixlore.dev>
In-Reply-To: <395578@nixpkgs.nixlore.dev>
References: <395578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395578/commits/a8dd816e19f64caf98e9ff6282363be0fc57ac7a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/15r10nk/inline-snapshot/blob/0.21.3/CHANGELOG.md
---
 .../development/python-modules/inline-snapshot/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index 03f450d6dd10..82f9f6ef8990 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -13,6 +13,7 @@
   pydantic,
   pyright,
   pytest-freezer,
+  pytest-mock,
   pytest-subtests,
   pytest-xdist,
   pytestCheckHook,
@@ -26,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "inline-snapshot";
-  version = "0.20.5";
+  version = "0.21.3";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -35,7 +36,7 @@ buildPythonPackage rec {
     owner = "15r10nk";
     repo = "inline-snapshot";
     tag = version;
-    hash = "sha256-hIOavNdD2SaYuvG1rdlIkVRALjaJDfXkanrlF9TcPo0=";
+    hash = "sha256-ll2wSSTr2QEUXE5liYw+JhcYsTEcJCWWTFXRagd6fCw=";
   };
 
   build-system = [ hatchling ];
@@ -61,6 +62,7 @@ buildPythonPackage rec {
     pydantic
     pyright
     pytest-freezer
+    pytest-mock
     pytest-subtests
     pytest-xdist
     pytestCheckHook
@@ -72,7 +74,6 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Tests don't play nice with pytest-xdist
     "tests/test_typing.py"
-    "tests/test_formating.py"
   ];
 
   meta = with lib; {
