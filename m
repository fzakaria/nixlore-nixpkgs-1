From: "Robin Quintero" <rquintero@fluidattacks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update pytest-mock
Date: Wed, 10 Jan 2024 19:07:56 +0000
Message-ID: <280091.patch.f5d6073cef4a@nixpkgs.nixlore.dev>
In-Reply-To: <280091@nixpkgs.nixlore.dev>
References: <280091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280091/commits/f5d6073cef4a5c3bd757ea56974a109b5d94e294
X-GitHub-Login: rohaquinlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pytest-mock to latest github version to support python 3.12
---
 .../python-modules/pytest-mock/default.nix    | 35 ++++++++++---------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mock/default.nix b/pkgs/development/python-modules/pytest-mock/default.nix
index f956a62e1a5a..449035559817 100644
--- a/pkgs/development/python-modules/pytest-mock/default.nix
+++ b/pkgs/development/python-modules/pytest-mock/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, buildPythonPackage
-, pythonAtLeast
-, pythonOlder
-, fetchPypi
-, pytest
-, pytest-asyncio
-, pytestCheckHook
-, setuptools
-, setuptools-scm
+{
+  lib,
+  buildPythonPackage,
+  pythonAtLeast,
+  pythonOlder,
+  fetchFromGitHub,
+  fetchpatch,
+  pytest,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
 }:
-
 buildPythonPackage rec {
   pname = "pytest-mock";
   version = "3.12.0";
@@ -17,9 +18,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-MaQPA4wiytMih7tDkyBURR/1WD/wlLym9nXfL4vBpuk=";
+  src = fetchFromGitHub {
+    owner = "pytest-dev";
+    repo = pname;
+    rev = "3d48ff90257daf6b3c50100bd5dd36faf34e70dc";
+    sha256 = "";
   };
 
   nativeBuildInputs = [
@@ -42,13 +45,13 @@ buildPythonPackage rec {
     "test_failure_message_with_no_name"
   ];
 
-  pythonImportsCheck = [ "pytest_mock" ];
+  pythonImportsCheck = ["pytest_mock"];
 
   meta = with lib; {
     description = "Thin wrapper around the mock package for easier use with pytest";
     homepage = "https://github.com/pytest-dev/pytest-mock";
     changelog = "https://github.com/pytest-dev/pytest-mock/blob/v${version}/CHANGELOG.rst";
     license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
+    maintainers = with maintainers; [dotlambda];
   };
 }
