From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.dbt-common: 1.3.0 -> 1.8.0
Date: Sat, 14 Sep 2024 21:45:09 +0000
Message-ID: <341916.patch.684fc6e79b83@nixpkgs.nixlore.dev>
In-Reply-To: <341916@nixpkgs.nixlore.dev>
References: <341916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341916/commits/684fc6e79b8365e9e99890e1150f81954459a3ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dbt-labs/dbt-common/blob/1.8.0/CHANGELOG.md
---
 .../python-modules/dbt-common/default.nix     | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index bf9a93abafab..0bb43248db08 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -1,34 +1,37 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
   agate,
+  buildPythonPackage,
   colorama,
+  deepdiff,
+  fetchPypi,
+  hatchling,
   isodate,
   jinja2,
   jsonschema,
   mashumaro,
   pathspec,
   protobuf,
-  python-dateutil,
-  requests,
-  typing-extensions,
   pytest-mock,
   pytest-xdist,
   pytestCheckHook,
+  python-dateutil,
+  pythonOlder,
+  requests,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.3.0";
+  version = "1.8.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "dbt-labs";
-    repo = "dbt-common";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-3UjwQy257ks21fQV0uZNKu5EsuzjlIAEcVtRWkR9x/4=";
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    pname = "dbt_common";
+    inherit version;
+    hash = "sha256-ehZ+a3zznnWMY9NJx9LfRtkV1vHiIH0HEhsYWfMbmb4=";
   };
 
   build-system = [ hatchling ];
@@ -38,6 +41,7 @@ buildPythonPackage rec {
   dependencies = [
     agate
     colorama
+    deepdiff
     isodate
     jinja2
     jsonschema
@@ -49,7 +53,8 @@ buildPythonPackage rec {
     typing-extensions
   ] ++ mashumaro.optional-dependencies.msgpack;
 
-  pythonImportsCheck = [ "dbt_common" ];
+  # Upstream stopped to tag the source fo rnow
+  doCheck = false;
 
   nativeCheckInputs = [
     pytest-mock
@@ -57,10 +62,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "dbt_common" ];
+
   meta = {
     description = "Shared common utilities for dbt-core and adapter implementations use";
     homepage = "https://github.com/dbt-labs/dbt-common";
-    changelog = "https://github.com/dbt-labs/dbt-common/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/dbt-labs/dbt-common/blob/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
