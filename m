From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] duckdb: move to by-name
Date: Tue, 11 Jun 2024 09:40:29 +0000
Message-ID: <319030.patch.167a30396bc9@nixpkgs.nixlore.dev>
In-Reply-To: <319030@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030/commits/167a30396bc9da9b68a448c3c81edadbff549bba
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckdb/package.nix            | 128 ++++++++++++++++++
 pkgs/by-name/du/duckdb/update.sh              |  45 ++++++
 pkgs/by-name/du/duckdb/versions.json          |   5 +
 pkgs/development/libraries/duckdb/default.nix | 128 ------------------
 pkgs/development/libraries/duckdb/update.sh   |  45 ------
 .../libraries/duckdb/versions.json            |   5 -
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 178 insertions(+), 180 deletions(-)
 create mode 100644 pkgs/by-name/du/duckdb/package.nix
 create mode 100755 pkgs/by-name/du/duckdb/update.sh
 create mode 100644 pkgs/by-name/du/duckdb/versions.json
 delete mode 100644 pkgs/development/libraries/duckdb/default.nix
 delete mode 100755 pkgs/development/libraries/duckdb/update.sh
 delete mode 100644 pkgs/development/libraries/duckdb/versions.json

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
new file mode 100644
index 000000000000..4ad7110df8b1
--- /dev/null
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -0,0 +1,128 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, openssl
+, openjdk11
+, python3
+, unixODBC
+, withJdbc ? false
+, withOdbc ? false
+}:
+
+let
+  enableFeature = yes: if yes then "ON" else "OFF";
+  versions = lib.importJSON ./versions.json;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "duckdb";
+  inherit (versions) rev version;
+
+  src = fetchFromGitHub {
+    # to update run:
+    # nix-shell maintainers/scripts/update.nix --argstr path duckdb
+    inherit (versions) hash;
+    owner = "duckdb";
+    repo = "duckdb";
+    rev = "refs/tags/v${finalAttrs.version}";
+  };
+
+  outputs = [ "out" "lib" "dev" ];
+
+  nativeBuildInputs = [ cmake ninja python3 ];
+  buildInputs = [ openssl ]
+    ++ lib.optionals withJdbc [ openjdk11 ]
+    ++ lib.optionals withOdbc [ unixODBC ];
+
+  cmakeFlags = [
+    "-DDUCKDB_EXTENSION_CONFIGS=${finalAttrs.src}/.github/config/in_tree_extensions.cmake"
+    "-DBUILD_ODBC_DRIVER=${enableFeature withOdbc}"
+    "-DJDBC_DRIVER=${enableFeature withJdbc}"
+    "-DOVERRIDE_GIT_DESCRIBE=v${finalAttrs.version}-0-g${finalAttrs.rev}"
+  ] ++ lib.optionals finalAttrs.doInstallCheck [
+    # development settings
+    "-DBUILD_UNITTESTS=ON"
+  ];
+
+  postInstall = ''
+    mkdir -p $lib
+    mv $out/lib $lib
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase =
+    let
+      excludes = map (pattern: "exclude:'${pattern}'") ([
+        "[s3]"
+        "Test closing database during long running query"
+        "Test using a remote optimizer pass in case thats important to someone"
+        "test/common/test_cast_hugeint.test"
+        "test/sql/copy/csv/test_csv_remote.test"
+        "test/sql/copy/parquet/test_parquet_remote.test"
+        "test/sql/copy/parquet/test_parquet_remote_foreign_files.test"
+        "test/sql/storage/compression/chimp/chimp_read.test"
+        "test/sql/storage/compression/chimp/chimp_read_float.test"
+        "test/sql/storage/compression/patas/patas_compression_ratio.test_coverage"
+        "test/sql/storage/compression/patas/patas_read.test"
+        "test/sql/json/read_json_objects.test"
+        "test/sql/json/read_json.test"
+        "test/sql/json/table/read_json_objects.test"
+        "test/sql/json/table/read_json.test"
+        "test/sql/copy/parquet/parquet_5968.test"
+        "test/fuzzer/pedro/buffer_manager_out_of_memory.test"
+        "test/sql/storage/compression/bitpacking/bitpacking_size_calculation.test"
+        "test/sql/copy/parquet/delta_byte_array_length_mismatch.test"
+        "test/sql/function/timestamp/test_icu_strptime.test"
+        "test/sql/timezone/test_icu_timezone.test"
+        "test/sql/copy/parquet/snowflake_lineitem.test"
+        "test/sql/copy/parquet/test_parquet_force_download.test"
+        "test/sql/copy/parquet/delta_byte_array_multiple_pages.test"
+        "test/sql/copy/csv/test_csv_httpfs_prepared.test"
+        "test/sql/copy/csv/test_csv_httpfs.test"
+        "test/sql/settings/test_disabled_file_system_httpfs.test"
+        "test/sql/copy/csv/parallel/test_parallel_csv.test"
+        "test/sql/copy/csv/parallel/csv_parallel_httpfs.test"
+        "test/common/test_cast_struct.test"
+        # test is order sensitive
+        "test/sql/copy/parquet/parquet_glob.test"
+        # these are only hidden if no filters are passed in
+        "[!hide]"
+        # this test apparently never terminates
+        "test/sql/copy/csv/auto/test_csv_auto.test"
+        # test expects installed file timestamp to be > 2024
+        "test/sql/table_function/read_text_and_blob.test"
+        # fails with Out of Memory Error
+        "test/sql/copy/parquet/batched_write/batch_memory_usage.test"
+        # wants http connection
+        "test/sql/copy/csv/recursive_query_csv.test"
+        "test/sql/copy/csv/test_mixed_lines.test"
+      ] ++ lib.optionals stdenv.isAarch64 [
+        "test/sql/aggregate/aggregates/test_kurtosis.test"
+        "test/sql/aggregate/aggregates/test_skewness.test"
+        "test/sql/function/list/aggregates/skewness.test"
+      ]);
+      LD_LIBRARY_PATH = lib.optionalString stdenv.isDarwin "DY" + "LD_LIBRARY_PATH";
+    in
+    ''
+      runHook preInstallCheck
+      (($(ulimit -n) < 1024)) && ulimit -n 1024
+
+      HOME="$(mktemp -d)" ${LD_LIBRARY_PATH}="$lib/lib" ./test/unittest ${toString excludes}
+
+      runHook postInstallCheck
+    '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    changelog = "https://github.com/duckdb/duckdb/releases/tag/v${finalAttrs.version}";
+    description = "Embeddable SQL OLAP Database Management System";
+    homepage = "https://duckdb.org/";
+    license = licenses.mit;
+    mainProgram = "duckdb";
+    maintainers = with maintainers; [ costrouc cpcloud paparodeo ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/by-name/du/duckdb/update.sh b/pkgs/by-name/du/duckdb/update.sh
new file mode 100755
index 000000000000..f3acd176ee86
--- /dev/null
+++ b/pkgs/by-name/du/duckdb/update.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p cacert curl jq moreutils nix-prefetch
+# shellcheck shell=bash
+
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+nixpkgs=$(while [[ ! -e .git ]]; do [[ ${PWD} != / ]] || exit 1; cd ..; done; echo "${PWD}")
+
+repo=duckdb
+owner=duckdb
+
+msg() {
+    echo "$*" >&2
+}
+
+json_get() {
+    jq -r "$1" < 'versions.json'
+}
+
+json_set() {
+    jq --arg x "$2" "$1 = \$x" < 'versions.json' | sponge 'versions.json'
+}
+
+get_latest() {
+    curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s \
+        "https://api.github.com/repos/${owner}/${repo}/releases/latest" | jq -r .tag_name
+}
+
+get_sha() {
+    curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s \
+        "https://api.github.com/repos/${owner}/${repo}/git/ref/tags/$1" | jq -r .object.sha
+}
+
+tag=$(get_latest)
+version=${tag/v/}
+
+[[ ${version} = $(json_get .version) ]] && { msg "${version} is up to date"; exit 0; }
+
+sha=$(get_sha "${tag}")
+sri=$(nix-prefetch -I nixpkgs="${nixpkgs}" -E "duckdb.overrideAttrs { version = \"${version}\"; }")
+
+json_set ".version" "${version}"
+json_set ".rev" "${sha}"
+json_set ".hash" "${sri}"
diff --git a/pkgs/by-name/du/duckdb/versions.json b/pkgs/by-name/du/duckdb/versions.json
new file mode 100644
index 000000000000..8ae8b4bc57d2
--- /dev/null
+++ b/pkgs/by-name/du/duckdb/versions.json
@@ -0,0 +1,5 @@
+{
+  "version": "1.0.0",
+  "rev": "1f98600c2cf8722a6d2f2d805bb4af5e701319fc",
+  "hash": "sha256-bzFxWv8+Ac8vZLd2OWJyu4T0/0dc7wykdOORMpx92Ic="
+}
diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
deleted file mode 100644
index 4ad7110df8b1..000000000000
--- a/pkgs/development/libraries/duckdb/default.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, ninja
-, openssl
-, openjdk11
-, python3
-, unixODBC
-, withJdbc ? false
-, withOdbc ? false
-}:
-
-let
-  enableFeature = yes: if yes then "ON" else "OFF";
-  versions = lib.importJSON ./versions.json;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "duckdb";
-  inherit (versions) rev version;
-
-  src = fetchFromGitHub {
-    # to update run:
-    # nix-shell maintainers/scripts/update.nix --argstr path duckdb
-    inherit (versions) hash;
-    owner = "duckdb";
-    repo = "duckdb";
-    rev = "refs/tags/v${finalAttrs.version}";
-  };
-
-  outputs = [ "out" "lib" "dev" ];
-
-  nativeBuildInputs = [ cmake ninja python3 ];
-  buildInputs = [ openssl ]
-    ++ lib.optionals withJdbc [ openjdk11 ]
-    ++ lib.optionals withOdbc [ unixODBC ];
-
-  cmakeFlags = [
-    "-DDUCKDB_EXTENSION_CONFIGS=${finalAttrs.src}/.github/config/in_tree_extensions.cmake"
-    "-DBUILD_ODBC_DRIVER=${enableFeature withOdbc}"
-    "-DJDBC_DRIVER=${enableFeature withJdbc}"
-    "-DOVERRIDE_GIT_DESCRIBE=v${finalAttrs.version}-0-g${finalAttrs.rev}"
-  ] ++ lib.optionals finalAttrs.doInstallCheck [
-    # development settings
-    "-DBUILD_UNITTESTS=ON"
-  ];
-
-  postInstall = ''
-    mkdir -p $lib
-    mv $out/lib $lib
-  '';
-
-  doInstallCheck = true;
-
-  installCheckPhase =
-    let
-      excludes = map (pattern: "exclude:'${pattern}'") ([
-        "[s3]"
-        "Test closing database during long running query"
-        "Test using a remote optimizer pass in case thats important to someone"
-        "test/common/test_cast_hugeint.test"
-        "test/sql/copy/csv/test_csv_remote.test"
-        "test/sql/copy/parquet/test_parquet_remote.test"
-        "test/sql/copy/parquet/test_parquet_remote_foreign_files.test"
-        "test/sql/storage/compression/chimp/chimp_read.test"
-        "test/sql/storage/compression/chimp/chimp_read_float.test"
-        "test/sql/storage/compression/patas/patas_compression_ratio.test_coverage"
-        "test/sql/storage/compression/patas/patas_read.test"
-        "test/sql/json/read_json_objects.test"
-        "test/sql/json/read_json.test"
-        "test/sql/json/table/read_json_objects.test"
-        "test/sql/json/table/read_json.test"
-        "test/sql/copy/parquet/parquet_5968.test"
-        "test/fuzzer/pedro/buffer_manager_out_of_memory.test"
-        "test/sql/storage/compression/bitpacking/bitpacking_size_calculation.test"
-        "test/sql/copy/parquet/delta_byte_array_length_mismatch.test"
-        "test/sql/function/timestamp/test_icu_strptime.test"
-        "test/sql/timezone/test_icu_timezone.test"
-        "test/sql/copy/parquet/snowflake_lineitem.test"
-        "test/sql/copy/parquet/test_parquet_force_download.test"
-        "test/sql/copy/parquet/delta_byte_array_multiple_pages.test"
-        "test/sql/copy/csv/test_csv_httpfs_prepared.test"
-        "test/sql/copy/csv/test_csv_httpfs.test"
-        "test/sql/settings/test_disabled_file_system_httpfs.test"
-        "test/sql/copy/csv/parallel/test_parallel_csv.test"
-        "test/sql/copy/csv/parallel/csv_parallel_httpfs.test"
-        "test/common/test_cast_struct.test"
-        # test is order sensitive
-        "test/sql/copy/parquet/parquet_glob.test"
-        # these are only hidden if no filters are passed in
-        "[!hide]"
-        # this test apparently never terminates
-        "test/sql/copy/csv/auto/test_csv_auto.test"
-        # test expects installed file timestamp to be > 2024
-        "test/sql/table_function/read_text_and_blob.test"
-        # fails with Out of Memory Error
-        "test/sql/copy/parquet/batched_write/batch_memory_usage.test"
-        # wants http connection
-        "test/sql/copy/csv/recursive_query_csv.test"
-        "test/sql/copy/csv/test_mixed_lines.test"
-      ] ++ lib.optionals stdenv.isAarch64 [
-        "test/sql/aggregate/aggregates/test_kurtosis.test"
-        "test/sql/aggregate/aggregates/test_skewness.test"
-        "test/sql/function/list/aggregates/skewness.test"
-      ]);
-      LD_LIBRARY_PATH = lib.optionalString stdenv.isDarwin "DY" + "LD_LIBRARY_PATH";
-    in
-    ''
-      runHook preInstallCheck
-      (($(ulimit -n) < 1024)) && ulimit -n 1024
-
-      HOME="$(mktemp -d)" ${LD_LIBRARY_PATH}="$lib/lib" ./test/unittest ${toString excludes}
-
-      runHook postInstallCheck
-    '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    changelog = "https://github.com/duckdb/duckdb/releases/tag/v${finalAttrs.version}";
-    description = "Embeddable SQL OLAP Database Management System";
-    homepage = "https://duckdb.org/";
-    license = licenses.mit;
-    mainProgram = "duckdb";
-    maintainers = with maintainers; [ costrouc cpcloud paparodeo ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/development/libraries/duckdb/update.sh b/pkgs/development/libraries/duckdb/update.sh
deleted file mode 100755
index f3acd176ee86..000000000000
--- a/pkgs/development/libraries/duckdb/update.sh
+++ /dev/null
@@ -1,45 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p cacert curl jq moreutils nix-prefetch
-# shellcheck shell=bash
-
-set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-nixpkgs=$(while [[ ! -e .git ]]; do [[ ${PWD} != / ]] || exit 1; cd ..; done; echo "${PWD}")
-
-repo=duckdb
-owner=duckdb
-
-msg() {
-    echo "$*" >&2
-}
-
-json_get() {
-    jq -r "$1" < 'versions.json'
-}
-
-json_set() {
-    jq --arg x "$2" "$1 = \$x" < 'versions.json' | sponge 'versions.json'
-}
-
-get_latest() {
-    curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s \
-        "https://api.github.com/repos/${owner}/${repo}/releases/latest" | jq -r .tag_name
-}
-
-get_sha() {
-    curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s \
-        "https://api.github.com/repos/${owner}/${repo}/git/ref/tags/$1" | jq -r .object.sha
-}
-
-tag=$(get_latest)
-version=${tag/v/}
-
-[[ ${version} = $(json_get .version) ]] && { msg "${version} is up to date"; exit 0; }
-
-sha=$(get_sha "${tag}")
-sri=$(nix-prefetch -I nixpkgs="${nixpkgs}" -E "duckdb.overrideAttrs { version = \"${version}\"; }")
-
-json_set ".version" "${version}"
-json_set ".rev" "${sha}"
-json_set ".hash" "${sri}"
diff --git a/pkgs/development/libraries/duckdb/versions.json b/pkgs/development/libraries/duckdb/versions.json
deleted file mode 100644
index 8ae8b4bc57d2..000000000000
--- a/pkgs/development/libraries/duckdb/versions.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "1.0.0",
-  "rev": "1f98600c2cf8722a6d2f2d805bb4af5e701319fc",
-  "hash": "sha256-bzFxWv8+Ac8vZLd2OWJyu4T0/0dc7wykdOORMpx92Ic="
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9acd42a75a8f..3b423ae619d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20266,8 +20266,6 @@ with pkgs;
 
   dssi = callPackage ../development/libraries/dssi { };
 
-  duckdb = callPackage ../development/libraries/duckdb { };
-
   easyloggingpp = callPackage ../development/libraries/easyloggingpp { };
 
   eccodes = callPackage ../development/libraries/eccodes {
