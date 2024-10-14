From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.dbt-common: 1.8.0 -> 1.11.0
Date: Mon, 14 Oct 2024 16:41:08 +0000
Message-ID: <348567.patch.e5a2d548ffbb@nixpkgs.nixlore.dev>
In-Reply-To: <348567@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567/commits/e5a2d548ffbbfce56effdfd3a042e04bec177c11
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet fully building, but with a Python package set that uses
protobuf4 instead of protobuf5, it is working.
---
 .../python-modules/dbt-common/default.nix     | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index f3bb688e2189..9b037341b490 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   buildPythonPackage,
   pythonOlder,
 
@@ -25,19 +25,24 @@
   pytestCheckHook,
   pytest-mock,
   pytest-xdist,
+  numpy,
 }:
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.8.0";
+  version = "1.11.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    pname = "dbt_common";
-    inherit version;
-    hash = "sha256-ehZ+a3zznnWMY9NJx9LfRtkV1vHiIH0HEhsYWfMbmb4=";
+  src = fetchFromGitHub {
+    owner = "dbt-labs";
+    repo = "dbt-common";
+    # Unfortunatly, upstream doesn't tag commits on GitHub, and the pypi source
+    # doesn't include tests. TODO: Write an update script that will detect the
+    # version from `dbt_common/__about__.py`.
+    rev = "ed11c6ceb4f29d4a79489469309d9ce9dd1757e6";
+    hash = "sha256-JA6hFQwF7h1tXyCxBVKGgyevdTxyYeN3I/Bwy9uoC0Y=";
   };
 
   build-system = [
@@ -47,6 +52,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "protobuf"
     "agate"
+    "deepdiff"
   ];
 
   dependencies = [
@@ -64,15 +70,17 @@ buildPythonPackage rec {
     typing-extensions
   ] ++ mashumaro.optional-dependencies.msgpack;
 
-  # Upstream stopped to tag the source fo rnow
-  doCheck = false;
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist
     pytest-mock
   ];
-
+  disabledTests = [
+    # Assertion errors (TODO: Notify upstream)
+    "test_create_print_json"
+    "test_events"
+    "test_extra_dict_on_event"
+  ];
   pythonImportsCheck = [ "dbt_common" ];
 
   meta = {
