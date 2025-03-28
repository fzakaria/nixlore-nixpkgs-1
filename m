From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.ibis-framework: use writableTmpDirAsHomeHook
Date: Fri, 28 Mar 2025 17:00:24 +0000
Message-ID: <394048.patch.b8456874097d@nixpkgs.nixlore.dev>
In-Reply-To: <394048@nixpkgs.nixlore.dev>
References: <394048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394048/commits/b8456874097d966c409de83c4dfef1a5e90daad7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index bb8dc934d2b9..46fa8a4fc2c3 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -30,6 +30,7 @@
   pytest-snapshot,
   pytest-timeout,
   pytest-xdist,
+  writableTmpDirAsHomeHook,
 
   # optional-dependencies
   # - bigquery
@@ -165,6 +166,7 @@ buildPythonPackage rec {
     # this dependency is still needed due to use of strict markers and
     # `pytest.mark.xdist_group` in the ibis codebase
     pytest-xdist
+    writableTmpDirAsHomeHook
   ] ++ lib.concatMap (name: optional-dependencies.${name}) testBackends;
 
   pytestFlagsArray = [
@@ -194,7 +196,6 @@ buildPythonPackage rec {
   '';
 
   preCheck = ''
-    HOME="$TMPDIR"
     export IBIS_TEST_DATA_DIRECTORY="ci/ibis-testing-data"
 
     # copy the test data to a directory
