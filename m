From: "Murph Murphy" <murph@clurictec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hatch: skip more hatch test failures on darwin
Date: Wed, 22 Jan 2025 21:13:06 +0000
Message-ID: <375934.patch.a0b581b98526@nixpkgs.nixlore.dev>
In-Reply-To: <375934@nixpkgs.nixlore.dev>
References: <375934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375934/commits/a0b581b98526ee9b09f542bdb3a1bb1de7a3ae32
X-GitHub-Login: skeet70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hatch/package.nix | 39 +++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index 5481f4f62aef..5a5aff9e0473 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -74,18 +74,33 @@ python3Packages.buildPythonApplication rec {
     export HOME=$(mktemp -d);
   '';
 
-  pytestFlagsArray = [
-    # AssertionError on the version metadata
-    # https://github.com/pypa/hatch/issues/1877
-    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_all"
-    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
-    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
-    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
-    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
-    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
-    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
-    "--deselect=tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
-  ];
+  pytestFlagsArray =
+    [
+      # AssertionError on the version metadata
+      # https://github.com/pypa/hatch/issues/1877
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_all"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
+      "--deselect=tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Dependency/versioning errors in the CLI tests, only seem to show up on Darwin
+      # https://github.com/pypa/hatch/issues/1893
+      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_pip"
+      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_uv"
+      "--deselect=tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists"
+      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies"
+      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config"
+      "--deselect=tests/cli/run/test_run.py::test_dependency_hash_checking"
+      "--deselect=tests/cli/run/test_run.py::test_sync_dependencies"
+      "--deselect=tests/cli/run/test_run.py::test_sync_project_dependencies"
+      "--deselect=tests/cli/run/test_run.py::test_sync_project_features"
+      "--deselect=tests/cli/version/test_version.py::test_no_compatibility_check_if_exists"
+    ];
 
   disabledTests =
     [
