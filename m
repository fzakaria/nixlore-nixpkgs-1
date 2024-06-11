From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] duckdb,python311Packages.duckdb: get git sha from tarball not update script
Date: Tue, 11 Jun 2024 09:40:30 +0000
Message-ID: <319030.patch.1c9d776cb647@nixpkgs.nixlore.dev>
In-Reply-To: <319030@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030/commits/1c9d776cb647def5d7fd4b4b467a15ad7c489b16
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

duckdb build requires the git sha-1. The sha is now extracted from the
tarball by decompressing the first 4k and passing the result to `git
get-tar-commit-id`. This replaces the update script which used the
github api to map a version to a sha which was then imported into the
derivation.
---
 pkgs/by-name/du/duckdb/package.nix            | 25 +++++++----
 pkgs/by-name/du/duckdb/update.sh              | 45 -------------------
 pkgs/by-name/du/duckdb/versions.json          |  5 ---
 .../python-modules/duckdb/default.nix         |  4 +-
 4 files changed, 19 insertions(+), 60 deletions(-)
 delete mode 100755 pkgs/by-name/du/duckdb/update.sh
 delete mode 100644 pkgs/by-name/du/duckdb/versions.json

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 4ad7110df8b1..a406e4047ac3 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, git
 , cmake
 , ninja
 , openssl
@@ -13,19 +14,26 @@
 
 let
   enableFeature = yes: if yes then "ON" else "OFF";
-  versions = lib.importJSON ./versions.json;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "duckdb";
-  inherit (versions) rev version;
+  version = "1.0.0";
 
   src = fetchFromGitHub {
-    # to update run:
-    # nix-shell maintainers/scripts/update.nix --argstr path duckdb
-    inherit (versions) hash;
     owner = "duckdb";
     repo = "duckdb";
     rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-6pP0MZs4IClszNcLTN+nkcuKml1rIG4FY/ybRV6nINU=";
+
+    # pull the git revision from the tar file and store it in .git/HEAD
+    nativeBuildInputs = [ git ];
+    # Ignore broken pipe error from gzip as git get-tar-common-id exits after
+    # reading 1k from the input stream.
+    postFetch = ''
+      mkdir "$out"/.git
+      (gzip -cd "$renamed" 2>/dev/null || true) | \
+        git get-tar-commit-id > "$out"/.git/HEAD
+    '';
   };
 
   outputs = [ "out" "lib" "dev" ];
@@ -39,12 +47,15 @@ stdenv.mkDerivation (finalAttrs: {
     "-DDUCKDB_EXTENSION_CONFIGS=${finalAttrs.src}/.github/config/in_tree_extensions.cmake"
     "-DBUILD_ODBC_DRIVER=${enableFeature withOdbc}"
     "-DJDBC_DRIVER=${enableFeature withJdbc}"
-    "-DOVERRIDE_GIT_DESCRIBE=v${finalAttrs.version}-0-g${finalAttrs.rev}"
   ] ++ lib.optionals finalAttrs.doInstallCheck [
     # development settings
     "-DBUILD_UNITTESTS=ON"
   ];
 
+  preConfigure = ''
+    cmakeFlagsArray+=( "-DOVERRIDE_GIT_DESCRIBE=v${finalAttrs.version}-0-g$(< .git/HEAD)" )
+  '';
+
   postInstall = ''
     mkdir -p $lib
     mv $out/lib $lib
@@ -114,8 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstallCheck
     '';
 
-  passthru.updateScript = ./update.sh;
-
   meta = with lib; {
     changelog = "https://github.com/duckdb/duckdb/releases/tag/v${finalAttrs.version}";
     description = "Embeddable SQL OLAP Database Management System";
diff --git a/pkgs/by-name/du/duckdb/update.sh b/pkgs/by-name/du/duckdb/update.sh
deleted file mode 100755
index f3acd176ee86..000000000000
--- a/pkgs/by-name/du/duckdb/update.sh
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
diff --git a/pkgs/by-name/du/duckdb/versions.json b/pkgs/by-name/du/duckdb/versions.json
deleted file mode 100644
index 8ae8b4bc57d2..000000000000
--- a/pkgs/by-name/du/duckdb/versions.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "1.0.0",
-  "rev": "1f98600c2cf8722a6d2f2d805bb4af5e701319fc",
-  "hash": "sha256-bzFxWv8+Ac8vZLd2OWJyu4T0/0dc7wykdOORMpx92Ic="
-}
diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 174230ae1108..400038b65743 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -18,7 +18,6 @@ buildPythonPackage rec {
   inherit (duckdb)
     patches
     pname
-    rev
     src
     version
     ;
@@ -27,6 +26,8 @@ buildPythonPackage rec {
   postPatch =
     (duckdb.postPatch or "")
     + ''
+      export OVERRIDE_GIT_DESCRIBE="v${version}-0-g$(< .git/HEAD)";
+
       # we can't use sourceRoot otherwise patches don't apply, because the patches apply to the C++ library
       cd tools/pythonpkg
 
@@ -40,7 +41,6 @@ buildPythonPackage rec {
   env = {
     BUILD_HTTPFS = 1;
     DUCKDB_BUILD_UNITY = 1;
-    OVERRIDE_GIT_DESCRIBE = "v${version}-0-g${rev}";
   };
 
   nativeBuildInputs = [
