From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.dbt-core: 1.9.3 -> 1.10.0b2
Date: Mon, 21 Apr 2025 13:11:26 +0000
Message-ID: <400528.patch.ca33c51d51da@nixpkgs.nixlore.dev>
In-Reply-To: <400528@nixpkgs.nixlore.dev>
References: <400528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400528/commits/ca33c51d51da959ec560b5cfc1e468749d930d88
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dbt-labs/dbt-core/compare/refs/tags/v1.9.3...refs/tags/v1.10.0b2

Changelog: https://github.com/dbt-labs/dbt-core/blob/v1.10.0b2/CHANGELOG.md
---
 .../python-modules/dbt-core/default.nix       | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index dce85a6395f1..fb57ff19af1c 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -1,14 +1,19 @@
 {
   lib,
-  agate,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  agate,
   click,
   daff,
   dbt-adapters,
   dbt-common,
   dbt-extractor,
   dbt-semantic-interfaces,
-  fetchFromGitHub,
   jinja2,
   logbook,
   mashumaro,
@@ -16,35 +21,41 @@
   packaging,
   pathspec,
   protobuf,
-  callPackage,
-  pythonOlder,
+  pydantic,
+  pydantic-settings,
   pytz,
   pyyaml,
   requests,
-  setuptools,
   snowplow-tracker,
   sqlparse,
   typing-extensions,
+
+  # passthru
+  callPackage,
 }:
 
 buildPythonPackage rec {
   pname = "dbt-core";
-  version = "1.9.3";
+  version = "1.10.0b2";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-core";
     tag = "v${version}";
-    hash = "sha256-kJyeXKETYYZIHyx1LeOVcC1ELQ9NkHFhkd8gb6cuzZc=";
+    hash = "sha256-MTrdpbPqdakFDmLKRFJ23u9hLgGhZ5T+r4om9HPBjkw=";
   };
 
+  postPatch = ''
+    substituteInPlace dbt/utils/artifact_upload.py \
+      --replace-fail \
+        "from pydantic import BaseSettings" \
+        "from pydantic_settings import BaseSettings"
+  '';
+
   sourceRoot = "${src.name}/core";
 
   pythonRelaxDeps = [
-    "protobuf"
     "agate"
     "click"
     "dbt-common"
@@ -54,6 +65,7 @@ buildPythonPackage rec {
     "networkx"
     "pathspec"
     "protobuf"
+    "pydantic"
     "urllib3"
   ];
 
@@ -76,6 +88,8 @@ buildPythonPackage rec {
     packaging
     pathspec
     protobuf
+    pydantic
+    pydantic-settings
     pytz
     pyyaml
     requests
@@ -91,7 +105,7 @@ buildPythonPackage rec {
     withAdapters = callPackage ./with-adapters.nix { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Enables data analysts and engineers to transform their data using the same practices that software engineers use to build applications";
     longDescription = ''
       The dbt tool needs adapters to data sources in order to work. The available
@@ -111,8 +125,8 @@ buildPythonPackage rec {
     '';
     homepage = "https://github.com/dbt-labs/dbt-core";
     changelog = "https://github.com/dbt-labs/dbt-core/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       mausch
       tjni
     ];
